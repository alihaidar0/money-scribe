import 'package:money_scribe/core/api/exports.dart' as api;
import 'package:money_scribe/core/dates/year_month.dart';
import 'package:money_scribe/core/debts/debt_enums.dart';
import 'package:money_scribe/core/errors/data_exception.dart';
import 'package:money_scribe/core/money/currency.dart';
import 'package:money_scribe/core/money/money.dart';
import 'package:money_scribe/core/payments/pay_cycle.dart';
import 'package:money_scribe/features/overview/domain/debt_choice.dart';
import 'package:money_scribe/features/overview/domain/month_overview.dart';
import 'package:money_scribe/features/overview/domain/overview_figures.dart';

/// Turns what the server sends about the Overview into the types of the app.
/// An answer the app cannot read at all (an unknown currency, an amount that
/// does not fit its currency) breaks the contract, so it is a
/// `ServerException`.
abstract final class OverviewWire {
  static Currency currency(api.CurrencyEnum wire) {
    return Currency.tryFromCode(wire.value) ?? (throw const ServerException());
  }

  /// The currency as the query of a call takes it.
  static api.CurrencyEnum currencyToQuery(Currency currency) {
    try {
      return api.CurrencyEnum.values.firstWhere(
        (e) => e.value == currency.code,
      );
    } catch (_) {
      throw const ServerException();
    }
  }

  static Money amount(String wire, Currency currency) {
    return Money.tryParse(wire, currency) ?? (throw const ServerException());
  }

  /// The figures of a total block.
  static OverviewFigures figuresFromTotal(
    api.OverviewTotal$Response wire,
    Currency currency,
  ) {
    Money money(String text) => amount(text, currency);
    return OverviewFigures(
      salary: money(wire.salary.value),
      recurringIncome: money(wire.recurringIncome.value),
      otherIncome: money(wire.incomeTransactions.value),
      fixedCosts: -money(wire.fixedCosts.value),
      purchases: -money(wire.purchases.value),
      debtMovements:
          money(wire.debtRepaymentsReceived.value) -
          money(wire.debtRepaymentsMade.value),
      reportedBalance: money(wire.balance.value),
    );
  }

  /// The figures of first part block.
  static OverviewFigures figuresFromFirstPart(
    api.OverviewFirstPart$Response wire,
    Currency currency,
  ) {
    Money money(String text) => amount(text, currency);
    return OverviewFigures(
      salary: money(wire.salary.value),
      recurringIncome: money(wire.recurringIncome.value),
      otherIncome: money(wire.incomeTransactions.value),
      fixedCosts: -money(wire.fixedCosts.value),
      purchases: -money(wire.purchases.value),
      debtMovements:
          money(wire.debtRepaymentsReceived.value) -
          money(wire.debtRepaymentsMade.value),
      reportedBalance: money(wire.balance.value),
    );
  }

  /// The figures of second part block.
  static OverviewFigures figuresFromSecondPart(
    api.OverviewSecondPart$Response wire,
    Currency currency,
  ) {
    Money money(String text) => amount(text, currency);
    return OverviewFigures(
      salary: money(wire.salary.value),
      recurringIncome: money(wire.recurringIncome.value),
      otherIncome: money(wire.incomeTransactions.value),
      fixedCosts: -money(wire.fixedCosts.value),
      purchases: -money(wire.purchases.value),
      debtMovements:
          money(wire.debtRepaymentsReceived.value) -
          money(wire.debtRepaymentsMade.value),
      reportedBalance: money(wire.balance.value),
    );
  }

  /// The overview, or `null` for a month with nothing in it. A month paid in
  /// two payments has both parts, a month paid once has neither; one part
  /// alone breaks the contract.
  static MonthOverview? overview(
    api.Overview$Response wire,
    YearMonth month, {
    required PayCycle partsCycle,
  }) {
    if (!wire.hasData) return null;

    final currencyEnum = api.CurrencyEnum.values.firstWhere(
      (e) => e.value == wire.currency.value,
      orElse: () => throw const ServerException(),
    );
    final currency = OverviewWire.currency(currencyEnum);

    final first = wire.firstPart;
    final second = wire.secondPart;
    return MonthOverview(
      month: month,
      total: figuresFromTotal(wire.total, currency),
      firstPart: figuresFromFirstPart(first, currency),
      secondPart: figuresFromSecondPart(second, currency),
      cycle: partsCycle,
      hasOtherCurrencies: wire.currencies.any(
        (other) => other.value != wire.currency.value,
      ),
    );
  }

  /// The debts that can be repaid, those past their due day first, as the
  /// debts report lists them in every currency.
  static List<DebtChoice> debtChoices(api.DebtsReport$Response wire) {
    DebtChoice choice(
      api.DebtLine$Response line,
      Currency currency,
      DebtStatus status,
    ) {
      final directionEnum = api.DebtDirectionEnum.values.firstWhere(
        (e) => e.value == line.direction.value,
        orElse: () => throw const ServerException(),
      );

      return DebtChoice(
        id: line.id,
        person: line.person,
        direction: switch (directionEnum) {
          api.DebtDirectionEnum.lent => DebtDirection.lent,
          api.DebtDirectionEnum.borrowed => DebtDirection.borrowed,
        },
        remaining: amount(line.remaining.value, currency),
        status: status,
      );
    }

    return [
      for (final block in wire.byCurrency)
        ...[
          () {
            final currencyEnum = api.CurrencyEnum.values.firstWhere(
              (e) => e.value == block.currency.value,
              orElse: () => throw const ServerException(),
            );
            final blockCurrency = currency(currencyEnum);
            return [
              for (final line in block.overdue)
                choice(line, blockCurrency, DebtStatus.overdue),
              for (final line in block.open)
                choice(line, blockCurrency, DebtStatus.open),
            ];
          }(),
        ].expand((x) => x),
    ];
  }
}
