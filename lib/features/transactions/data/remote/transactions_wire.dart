import 'package:money_scribe/core/api/exports.dart' as api;
import 'package:money_scribe/core/categories/category_icon.dart';
import 'package:money_scribe/core/dates/year_month.dart';
import 'package:money_scribe/core/errors/data_exception.dart';
import 'package:money_scribe/core/money/currency.dart';
import 'package:money_scribe/core/money/money.dart';
import 'package:money_scribe/core/payments/pay_cycle.dart';
import 'package:money_scribe/core/payments/period_scope.dart';
import 'package:money_scribe/features/transactions/domain/account.dart';
import 'package:money_scribe/features/transactions/domain/transaction.dart';
import 'package:money_scribe/features/transactions/domain/transaction_category.dart';
import 'package:money_scribe/features/transactions/domain/transactions_page.dart';

/// Turns what the server sends about accounts, categories and transactions
/// into the types of the app, and back. A value the app does not know yet (a
/// new kind of account, a new icon) is shown as the plainest one, so a newer
/// server never breaks an older app. An answer the app cannot read at all (an
/// unknown currency, an amount that does not fit its currency, an unknown kind
/// of transaction) breaks the contract, so it is a `ServerException`.
abstract final class TransactionsWire {
  static Account account(api.Account$Response wire) {
    return Account(
      id: wire.id,
      name: wire.name,
      kind: accountKind(wire.kind),
      version: wire.version,
    );
  }

  static AccountKind accountKind(api.AccountKind kind) {
    return switch (kind.value) {
      'card' => AccountKind.card,
      'cash' => AccountKind.cash,
      'other' => AccountKind.other,
      _ => AccountKind.other,
    };
  }

  static api.AccountKindEnum accountKindToWire(AccountKind kind) {
    return switch (kind) {
      AccountKind.card => api.AccountKindEnum.card,
      AccountKind.cash => api.AccountKindEnum.cash,
      AccountKind.other => api.AccountKindEnum.other,
    };
  }

  static TransactionCategory category(api.Category$Response wire) {
    return TransactionCategory(
      id: wire.id,
      name: wire.name,
      icon: icon(wire.icon),
      kind: categoryKind(wire.kind),
      isCustom: wire.isCustom,
      key: wire.key,
      version: wire.version,
    );
  }

  static CategoryKind categoryKind(api.CategoryKind kind) {
    return switch (kind.value) {
      'expense' => CategoryKind.expense,
      'income' => CategoryKind.income,
      'both' => CategoryKind.both,
      _ => CategoryKind.both,
    };
  }

  /// The icon of the slug the server sent; `other` for one the app does not
  /// know.
  static CategoryIcon icon(String slug) {
    for (final icon in CategoryIcon.values) {
      if (icon.name == slug) return icon;
    }
    return CategoryIcon.other;
  }

  /// The icon as the server accepts it for a category the person makes. The
  /// picker offers only [CategoryIcon.choices], which the server knows all.
  static api.IconEnum iconToWire(CategoryIcon icon) {
    return switch (icon) {
      CategoryIcon.gifts => api.IconEnum.gifts,
      CategoryIcon.health => api.IconEnum.health,
      CategoryIcon.entertainment => api.IconEnum.entertainment,
      CategoryIcon.shopping => api.IconEnum.shopping,
      CategoryIcon.education => api.IconEnum.education,
      CategoryIcon.travel => api.IconEnum.travel,
      CategoryIcon.subscriptions => api.IconEnum.subscriptions,
      _ => api.IconEnum.other,
    };
  }

  static Currency currency(api.CurrencyEnum wire) {
    return Currency.tryFromCode(wire.value) ?? (throw const ServerException());
  }

  static api.CurrencyEnum currencyToWire(Currency currency) {
    try {
      return api.CurrencyEnum.values.firstWhere(
        (e) => e.value == currency.code,
      );
    } catch (_) {
      throw const ServerException();
    }
  }

  static TransactionKind transactionKind(String value) {
    return switch (value) {
      'expense' => TransactionKind.expense,
      'income' => TransactionKind.income,
      _ => throw const ServerException(),
    };
  }

  static api.KindEnum transactionKindToWire(TransactionKind kind) {
    return switch (kind) {
      TransactionKind.expense => api.KindEnum.expense,
      TransactionKind.income => api.KindEnum.income,
    };
  }

  /// A day as a calendar day: midnight of the day, whatever the zone.
  static DateTime day(String dateString) {
    final date = DateTime.parse(dateString);
    return DateTime(date.year, date.month, date.day);
  }

  static String dayToWire(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  static Transaction transaction(api.Transaction$Response wire) {
    final currency = TransactionsWire.currency(
      api.CurrencyEnum.values.firstWhere(
        (e) => e.value == wire.currency.value,
        orElse: () => throw const ServerException(),
      ),
    );

    return Transaction(
      id: wire.id,
      amount:
          Money.tryParse(wire.amount.value, currency) ??
          (throw const ServerException()),
      kind: transactionKind(wire.kind.value),
      date: day(wire.date),
      categoryId: wire.categoryId,
      accountId: wire.accountId,
      note: wire.note,
      part: part(wire.part?.value, wire.partMonth),
      version: wire.version,
    );
  }

  /// The payment an income joins, or `null` for an expense. A part without
  /// its month, or the reverse, breaks the contract.
  static PayPart? part(String? wirePart, String? wireMonth) {
    if (wirePart == null && wireMonth == null) return null;
    final month = YearMonth.tryParse(wireMonth);
    return switch (wirePart) {
      'first' when month != null => PayPart(month, PeriodScope.firstPart),
      'second' when month != null => PayPart(month, PeriodScope.secondPart),
      _ => throw const ServerException(),
    };
  }

  /// The part to send for a draft: both fields, or none for the part nearest
  /// to the day.
  static (api.PartEnum?, String?) partToWire(PayPart? part) {
    if (part == null) return (null, null);
    return (
      part.part == PeriodScope.firstPart
          ? api.PartEnum.first
          : api.PartEnum.second,
      part.month.param,
    );
  }

  static DayTotal dayTotal(api.DayTotal$Response wire) {
    return DayTotal(
      date: day(wire.date),
      totals: [
        for (final item in wire.totals)
          () {
            final currencyEnum = api.CurrencyEnum.values.firstWhere(
              (e) => e.value == item.currency.value,
              orElse: () => throw const ServerException(),
            );
            return Money.tryParse(item.total.value, currency(currencyEnum)) ??
                (throw const ServerException());
          }(),
      ],
    );
  }
}
