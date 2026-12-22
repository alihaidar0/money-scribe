import 'package:money_scribe/core/api/exports.dart' as api;
import 'package:money_scribe/core/categories/category_icon.dart';
import 'package:money_scribe/core/dates/year_month.dart';
import 'package:money_scribe/core/debts/debt_enums.dart';
import 'package:money_scribe/core/errors/data_exception.dart';
import 'package:money_scribe/core/money/currency.dart';
import 'package:money_scribe/core/money/money.dart';
import 'package:money_scribe/core/payments/pay_cycle.dart';
import 'package:money_scribe/features/reports/domain/category_spend.dart';
import 'package:money_scribe/features/reports/domain/debts_report.dart';
import 'package:money_scribe/features/reports/domain/month_report.dart';
import 'package:money_scribe/features/reports/domain/period_report.dart';

/// Turns what the server sends for the Reports into the types of the app. An
/// answer the app cannot read at all (an unknown currency, an amount that does
/// not fit its currency) breaks the contract, so it is a `ServerException`.
abstract final class ReportsWire {
  static Currency currency(api.CurrencyEnum wire) {
    return Currency.tryFromCode(wire.value) ?? (throw const ServerException());
  }

  /// The currency as the query of a call takes it.
  static String currencyToQuery(Currency currency) {
    return currency.code;
  }

  static Money amount(String wire, Currency currency) {
    return Money.tryParse(wire, currency) ?? (throw const ServerException());
  }

  static CategoryIcon icon(String slug) {
    for (final icon in CategoryIcon.values) {
      if (icon.name == slug) return icon;
    }
    return CategoryIcon.other;
  }

  static CategorySpend category(
    api.CategorySpend$Response wire,
    Currency currency,
  ) {
    return CategorySpend(
      categoryId: wire.categoryId,
      key: wire.categoryKey,
      name: wire.name,
      icon: icon(wire.icon),
      amount: amount(wire.amount.value, currency),
    );
  }

  /// One period of the report from total block.
  static PeriodReport periodFromTotal({
    required api.OverviewTotal$Response total,
    required List<api.CategorySpend$Response> categories,
    required Currency currency,
  }) {
    Money money(String text) => amount(text, currency);
    final fixedCosts = money(total.fixedCosts.value);
    final slices = [
      for (final category in categories)
        if (money(category.amount.value).isPositive)
          ReportsWire.category(category, currency),
      if (fixedCosts.isPositive) CategorySpend.fixedCosts(fixedCosts),
    ];
    final indexed = [for (var i = 0; i < slices.length; i++) (i, slices[i])]
      ..sort((a, b) {
        final byAmount = b.$2.amount.compareTo(a.$2.amount);
        return byAmount != 0 ? byAmount : a.$1.compareTo(b.$1);
      });
    return PeriodReport(
      income:
          money(total.salary.value) +
          money(total.recurringIncome.value) +
          money(total.incomeTransactions.value),
      spent: fixedCosts + money(total.purchases.value),
      categories: [for (final entry in indexed) entry.$2],
    );
  }

  /// One period of the report from first part block.
  static PeriodReport periodFromFirstPart({
    required api.OverviewFirstPart$Response firstPart,
    required List<api.CategorySpend$Response> categories,
    required Currency currency,
  }) {
    Money money(String text) => amount(text, currency);
    final fixedCosts = money(firstPart.fixedCosts.value);
    final slices = [
      for (final category in categories)
        if (money(category.amount.value).isPositive)
          ReportsWire.category(category, currency),
      if (fixedCosts.isPositive) CategorySpend.fixedCosts(fixedCosts),
    ];
    final indexed = [for (var i = 0; i < slices.length; i++) (i, slices[i])]
      ..sort((a, b) {
        final byAmount = b.$2.amount.compareTo(a.$2.amount);
        return byAmount != 0 ? byAmount : a.$1.compareTo(b.$1);
      });
    return PeriodReport(
      income:
          money(firstPart.salary.value) +
          money(firstPart.recurringIncome.value) +
          money(firstPart.incomeTransactions.value),
      spent: fixedCosts + money(firstPart.purchases.value),
      categories: [for (final entry in indexed) entry.$2],
    );
  }

  /// One period of the report from second part block.
  static PeriodReport periodFromSecondPart({
    required api.OverviewSecondPart$Response secondPart,
    required List<api.CategorySpend$Response> categories,
    required Currency currency,
  }) {
    Money money(String text) => amount(text, currency);
    final fixedCosts = money(secondPart.fixedCosts.value);
    final slices = [
      for (final category in categories)
        if (money(category.amount.value).isPositive)
          ReportsWire.category(category, currency),
      if (fixedCosts.isPositive) CategorySpend.fixedCosts(fixedCosts),
    ];
    final indexed = [for (var i = 0; i < slices.length; i++) (i, slices[i])]
      ..sort((a, b) {
        final byAmount = b.$2.amount.compareTo(a.$2.amount);
        return byAmount != 0 ? byAmount : a.$1.compareTo(b.$1);
      });
    return PeriodReport(
      income:
          money(secondPart.salary.value) +
          money(secondPart.recurringIncome.value) +
          money(secondPart.incomeTransactions.value),
      spent: fixedCosts + money(secondPart.purchases.value),
      categories: [for (final entry in indexed) entry.$2],
    );
  }

  /// The report of a month, or `null` for a month with nothing in it. A month
  /// paid in two payments has both parts, in the overview and in the report;
  /// one part alone breaks the contract.
  static MonthReport? month({
    required api.Overview$Response overviewData,
    required api.MonthReport$Response report,
    required YearMonth month,
    required PayCycle partsCycle,
  }) {
    if (!overviewData.hasData) return null;
    final currencyWire = api.CurrencyEnum.values.firstWhere(
      (e) => e.value == overviewData.currency.value,
      orElse: () => throw const ServerException(),
    );
    final currency = ReportsWire.currency(currencyWire);
    final first = overviewData.firstPart;
    final second = overviewData.secondPart;
    final firstSlice = report.firstPart;
    final secondSlice = report.secondPart;
    return MonthReport(
      month: month,
      total: periodFromTotal(
        total: overviewData.total,
        categories: report.categories,
        currency: currency,
      ),
      firstPart: periodFromFirstPart(
        firstPart: first,
        categories: firstSlice.categories,
        currency: currency,
      ),
      secondPart: periodFromSecondPart(
        secondPart: second,
        categories: secondSlice.categories,
        currency: currency,
      ),
      cycle: partsCycle,
      hasOtherCurrencies: overviewData.currencies.any(
        (other) => other.value != overviewData.currency.value,
      ),
    );
  }

  /// Where the debts stand in [currency]: its totals and its unsettled debts.
  /// Debts in other currencies are left out, and the report says that some
  /// exist.
  static DebtsReport debts(api.DebtsReport$Response wire, Currency currency) {
    DebtReportItem item(api.DebtLine$Response line, DebtStatus status) {
      final directionValue = line.direction.value;
      return DebtReportItem(
        id: line.id,
        person: line.person,
        direction: switch (directionValue) {
          'lent' => DebtDirection.lent,
          'borrowed' => DebtDirection.borrowed,
          _ => throw const ServerException(),
        },
        remaining: amount(line.remaining.value, currency),
        status: status,
        dueDate: line.dueDate == null ? null : DateTime.parse(line.dueDate!),
      );
    }

    final own = [
      for (final block in wire.byCurrency)
        if (ReportsWire.currency(
              api.CurrencyEnum.values.firstWhere(
                (e) => e.value == block.currency.value,
                orElse: () => throw const ServerException(),
              ),
            ) ==
            currency)
          block,
    ];
    final block = own.firstOrNull;
    return DebtsReport(
      owedToYou: block == null
          ? Money.zero(currency)
          : amount(block.owedToYou.value, currency),
      youOwe: block == null
          ? Money.zero(currency)
          : amount(block.youOwe.value, currency),
      overdue: [
        if (block != null)
          for (final line in block.overdue) item(line, DebtStatus.overdue),
      ],
      open: [
        if (block != null)
          for (final line in block.open) item(line, DebtStatus.open),
      ],
      hasOtherCurrencies: wire.byCurrency.length > own.length,
    );
  }
}
