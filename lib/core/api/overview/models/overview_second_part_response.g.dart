// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_second_part_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OverviewSecondPart$Response _$OverviewSecondPart$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'salary',
      'recurring_income',
      'fixed_costs',
      'income_transactions',
      'purchases',
      'debt_repayments_received',
      'debt_repayments_made',
      'balance',
    ],
  );
  return OverviewSecondPart$Response(
    salary: OverviewSecondPart$Response._read_salary(json['salary']),
    recurringIncome: OverviewSecondPart$Response._read_recurringIncome(
      json['recurring_income'],
    ),
    fixedCosts: OverviewSecondPart$Response._read_fixedCosts(
      json['fixed_costs'],
    ),
    incomeTransactions: OverviewSecondPart$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: OverviewSecondPart$Response._read_purchases(json['purchases']),
    debtRepaymentsReceived:
        OverviewSecondPart$Response._read_debtRepaymentsReceived(
          json['debt_repayments_received'],
        ),
    debtRepaymentsMade: OverviewSecondPart$Response._read_debtRepaymentsMade(
      json['debt_repayments_made'],
    ),
    balance: OverviewSecondPart$Response._read_balance(json['balance']),
    additionalProperties:
        OverviewSecondPart$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : OverviewSecondPart$Response._readExtras(
            OverviewSecondPart$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$OverviewSecondPart$ResponseToJson(
  OverviewSecondPart$Response instance,
) => <String, dynamic>{
  'salary': OverviewSecondPart$Response._write_salary(instance.salary),
  'recurring_income': OverviewSecondPart$Response._write_recurringIncome(
    instance.recurringIncome,
  ),
  'fixed_costs': OverviewSecondPart$Response._write_fixedCosts(
    instance.fixedCosts,
  ),
  'income_transactions': OverviewSecondPart$Response._write_incomeTransactions(
    instance.incomeTransactions,
  ),
  'purchases': OverviewSecondPart$Response._write_purchases(instance.purchases),
  'debt_repayments_received':
      OverviewSecondPart$Response._write_debtRepaymentsReceived(
        instance.debtRepaymentsReceived,
      ),
  'debt_repayments_made': OverviewSecondPart$Response._write_debtRepaymentsMade(
    instance.debtRepaymentsMade,
  ),
  'balance': OverviewSecondPart$Response._write_balance(instance.balance),
};
