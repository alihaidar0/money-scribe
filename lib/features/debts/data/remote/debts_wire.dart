import 'package:money_scribe/core/api/exports.dart' as api;
import 'package:money_scribe/core/debts/debt_enums.dart';
import 'package:money_scribe/core/errors/data_exception.dart';
import 'package:money_scribe/core/money/currency.dart';
import 'package:money_scribe/core/money/money.dart';
import 'package:money_scribe/features/debts/domain/debt.dart';

/// Turns what the server sends about debts and repayments into the types of
/// the app, and back. An answer the app cannot read at all (an unknown
/// currency or direction, an amount that does not fit its currency) breaks the
/// contract, so it is a `ServerException`; a status the app does not know yet
/// is worked out by the app instead.
abstract final class DebtsWire {
  static Currency currency(api.CurrencyEnum wire) {
    return Currency.tryFromCode(wire.value) ?? (throw const ServerException());
  }

  static api.CurrencyEnum currencyToWire(Currency currency) {
    // Find matching enum by value
    try {
      return api.CurrencyEnum.values.firstWhere(
        (e) => e.value == currency.code,
      );
    } catch (_) {
      throw const ServerException();
    }
  }

  static DebtDirection direction(api.DebtDirectionEnum wire) {
    return switch (wire) {
      api.DebtDirectionEnum.lent => DebtDirection.lent,
      api.DebtDirectionEnum.borrowed => DebtDirection.borrowed,
    };
  }

  static api.DebtDirectionEnum directionToWire(DebtDirection direction) {
    return switch (direction) {
      DebtDirection.lent => api.DebtDirectionEnum.lent,
      DebtDirection.borrowed => api.DebtDirectionEnum.borrowed,
    };
  }

  /// The status the server worked out, or `null` for one the app does not
  /// know.
  static DebtStatus? status(api.DebtStatusEnum wire) {
    return switch (wire) {
      api.DebtStatusEnum.open => DebtStatus.open,
      api.DebtStatusEnum.overdue => DebtStatus.overdue,
      api.DebtStatusEnum.settled => DebtStatus.settled,
    };
  }

  /// A day as a calendar day: midnight of the day, whatever the zone.
  static DateTime day(String dateString) {
    final date = DateTime.parse(dateString);
    return DateTime(date.year, date.month, date.day);
  }

  static String dayToWire(DateTime date) {
    // Format as YYYY-MM-DD
    return '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  static Money amount(String wire, Currency currency) {
    return Money.tryParse(wire, currency) ?? (throw const ServerException());
  }

  static Repayment repayment(api.Repayment$Response wire, Currency currency) {
    return Repayment(
      id: wire.id,
      amount: amount(wire.amount.value, currency),
      date: day(wire.date),
      version: wire.version,
    );
  }

  static Debt debt(api.Debt$Response wire) {
    final currencyEnum = api.CurrencyEnum.values.firstWhere(
      (e) => e.value == wire.currency.value,
      orElse: () => throw const ServerException(),
    );
    final currency = DebtsWire.currency(currencyEnum);

    final directionEnum = api.DebtDirectionEnum.values.firstWhere(
      (e) => e.value == wire.direction.value,
      orElse: () => throw const ServerException(),
    );

    // Handle unknown status values by returning null for reportedStatus
    api.DebtStatusEnum? statusEnum;
    try {
      statusEnum = api.DebtStatusEnum.values.firstWhere(
        (e) => e.value == wire.status.value,
      );
    } on StateError {
      statusEnum = null;
    }

    return Debt(
      id: wire.id,
      direction: direction(directionEnum),
      person: wire.person,
      amount: amount(wire.amount.value, currency),
      startDate: day(wire.startDate),
      dueDate: wire.dueDate == null ? null : day(wire.dueDate!),
      note: wire.note,
      repayments: [
        for (final item in wire.repayments) repayment(item, currency),
      ],
      version: wire.version,
      reportedStatus: statusEnum != null ? status(statusEnum) : null,
    );
  }
}
