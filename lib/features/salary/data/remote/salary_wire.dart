import 'package:money_scribe/core/api/exports.dart' as api;
import 'package:money_scribe/core/dates/year_month.dart';
import 'package:money_scribe/core/errors/data_exception.dart';
import 'package:money_scribe/core/money/currency.dart';
import 'package:money_scribe/core/money/money.dart';
import 'package:money_scribe/core/payments/payment_mode.dart';
import 'package:money_scribe/features/salary/domain/fixed_item.dart';
import 'package:money_scribe/features/salary/domain/salary_defaults.dart';
import 'package:money_scribe/features/salary/domain/salary_figures.dart';
import 'package:money_scribe/features/salary/domain/salary_inputs.dart';
import 'package:money_scribe/features/salary/domain/salary_month.dart';
import 'package:money_scribe/features/salary/domain/salary_result.dart';

/// Turns what the server sends into the types of the app, and back. An answer
/// the app cannot read (an unknown currency, an amount that does not fit its
/// currency, a month that is not `YYYY-MM`) breaks the contract, so it is a
/// `ServerException`.
abstract final class SalaryWire {
  static Currency currency(api.CurrencyEnum wire) {
    return Currency.tryFromCode(wire.value) ?? (throw const ServerException());
  }

  static api.CurrencyEnum currencyToWire(Currency currency) {
    return api.CurrencyEnum.values.firstWhere((e) => e.value == currency.code);
  }

  /// An amount as the server writes it: a decimal string with the digits of
  /// the currency.
  static Money money(String text, Currency currency) {
    return Money.tryParse(text, currency) ?? (throw const ServerException());
  }

  static PaymentMode paymentMode(api.PaymentModeEnum wire) {
    return switch (wire) {
      api.PaymentModeEnum.onePayment => PaymentMode.onePayment,
      api.PaymentModeEnum.twoPayments => PaymentMode.twoPayments,
    };
  }

  static api.PaymentModeEnum paymentModeToWire(PaymentMode mode) {
    return switch (mode) {
      PaymentMode.onePayment => api.PaymentModeEnum.onePayment,
      PaymentMode.twoPayments => api.PaymentModeEnum.twoPayments,
    };
  }

  static SalaryMonth month(api.SalaryMonth$Response wire) {
    final month = YearMonth.tryParse(wire.month);
    if (month == null) throw const ServerException();
    final currencyEnum = api.CurrencyEnum.values.firstWhere(
      (e) => e.value == wire.currency.value,
      orElse: () => throw const ServerException(),
    );
    final currency = SalaryWire.currency(currencyEnum);
    final paymentModeEnum = api.PaymentModeEnum.values.firstWhere(
      (e) => e.value == wire.paymentMode.value,
      orElse: () => throw const ServerException(),
    );
    final mode = paymentMode(paymentModeEnum);
    return SalaryMonth(
      month: month,
      inputs: SalaryInputs(
        baseSalary: money(wire.baseSalary.value, currency),
        foodPerDay: money(wire.foodPerDay.value, currency),
        workingDaysInMonth: wire.workingDaysInMonth,
        workingHoursInMonth: wire.workingHoursInMonth,
        extraHoursHundredths: wire.extraHoursHundredths,
        taxRateBasisPoints: wire.taxRateBasisPoints,
        paymentMode: mode,
        workingDaysFirstHalf: wire.workingDaysFirstHalf ?? 0,
      ),
      firstPayDay: wire.firstPayDay,
      secondPayDay: wire.secondPayDay,
      version: wire.version,
      figures: figures(wire, currency, mode),
    );
  }

  /// What the server calculated for [wire]. The payments must be the ones
  /// the month's [mode] has and add up to the total after tax; otherwise the
  /// answer breaks the contract.
  static SalaryFigures figures(
    api.SalaryMonth$Response wire,
    Currency currency,
    PaymentMode mode,
  ) {
    Money? payment(String part) {
      for (final entry in wire.payments) {
        if (entry.part.value == part)
          return money(entry.amount.value, currency);
      }
      return null;
    }

    final first = payment('first');
    final second = payment('second');
    final twoPayments = mode == PaymentMode.twoPayments;
    final payments = [?first, ?second];
    if (first == null ||
        (second != null) != twoPayments ||
        wire.payments.length != payments.length) {
      throw const ServerException();
    }

    final results = wire.results;
    final totalAfterTax = money(results.totalAfterTax.value, currency);
    final paid = payments.fold(Money.zero(currency), (sum, pay) => sum + pay);
    if (paid != totalAfterTax) throw const ServerException();

    final balances = wire.balances;
    final secondBalance = balances.second;
    return SalaryFigures(
      result: SalaryResult(
        foodAllowance: money(results.foodAllowance.value, currency),
        extraHoursPay: money(results.extraHoursPay.value, currency),
        incomeBeforeTax: money(results.incomeBeforeTax.value, currency),
        tax: money(results.tax.value, currency),
        totalAfterTax: totalAfterTax,
        payments: payments,
      ),
      balances: SalaryBalances(
        first: money(balances.first.value, currency),
        second: secondBalance == null
            ? null
            : money(secondBalance.value, currency),
        month: money(balances.month.value, currency),
      ),
    );
  }

  /// The inputs of a month to save. The days of the first half go only with
  /// two payments; the server refuses them otherwise.
  static api.SalaryMonthInputRequest monthInput(SalaryMonth month) {
    final inputs = month.inputs;
    return api.SalaryMonthInputRequest(
      currency: api.CurrencyEnum.values.firstWhere(
        (e) => e.value == inputs.baseSalary.currency.code,
        orElse: () => throw const ServerException(),
      ),
      baseSalary: api.Amount(inputs.baseSalary.toDecimalString()),
      foodPerDay: api.Amount(inputs.foodPerDay.toDecimalString()),
      workingDaysInMonth: inputs.workingDaysInMonth,
      workingHoursInMonth: inputs.workingHoursInMonth,
      extraHoursHundredths: inputs.extraHoursHundredths,
      taxRateBasisPoints: inputs.taxRateBasisPoints,
      paymentMode: api.PaymentModeEnum.values.firstWhere(
        (e) => e.value == paymentModeToWire(inputs.paymentMode),
        orElse: () => throw const ServerException(),
      ),
      workingDaysFirstHalf: inputs.paymentMode == PaymentMode.twoPayments
          ? inputs.workingDaysFirstHalf
          : null,
      firstPayDay: month.firstPayDay,
      secondPayDay: month.secondPayDay,
    );
  }

  static SalaryDefaults defaults(api.Defaults$Response wire) {
    final currencyEnum = api.CurrencyEnum.values.firstWhere(
      (e) => e.value == wire.currency.value,
      orElse: () => throw const ServerException(),
    );
    final currency = SalaryWire.currency(currencyEnum);
    final paymentModeEnum = api.PaymentModeEnum.values.firstWhere(
      (e) => e.value == wire.paymentMode.value,
      orElse: () => throw const ServerException(),
    );
    final baseSalary = wire.baseSalary;
    final foodPerDay = wire.foodPerDay;
    return SalaryDefaults(
      paymentMode: paymentMode(paymentModeEnum),
      firstPayDay: wire.firstPayDay,
      secondPayDay: wire.secondPayDay,
      currency: currency,
      baseSalary: baseSalary == null ? null : money(baseSalary.value, currency),
      foodPerDay: foodPerDay == null ? null : money(foodPerDay.value, currency),
      workingHoursInMonth: wire.workingHoursInMonth,
      taxRateBasisPoints: wire.taxRateBasisPoints,
    );
  }

  static FixedItem fixedItem(api.FixedItem$Response wire) {
    final currencyEnum = api.CurrencyEnum.values.firstWhere(
      (e) => e.value == wire.currency.value,
      orElse: () => throw const ServerException(),
    );
    final currency = SalaryWire.currency(currencyEnum);
    return FixedItem(
      id: wire.id,
      name: wire.name,
      amount: money(wire.amount.value, currency),
      kind: switch (wire.kind.value) {
        'income' => FixedItemKind.income,
        'expense' => FixedItemKind.expense,
        _ => throw const ServerException(),
      },
      part: switch (wire.part.value) {
        'first' => FixedItemPart.first,
        'second' => FixedItemPart.second,
        _ => throw const ServerException(),
      },
      day: wire.day,
      version: wire.version,
    );
  }

  static String kindToWire(FixedItemKind kind) {
    return switch (kind) {
      FixedItemKind.income => 'income',
      FixedItemKind.expense => 'expense',
    };
  }

  static String partToWire(FixedItemPart part) {
    return switch (part) {
      FixedItemPart.first => 'first',
      FixedItemPart.second => 'second',
    };
  }
}
