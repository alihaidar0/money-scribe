// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_total_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OverviewTotal$Response _$OverviewTotal$ResponseFromJson(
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
  return OverviewTotal$Response(
    salary: OverviewTotal$Response._read_salary(json['salary']),
    recurringIncome: OverviewTotal$Response._read_recurringIncome(
      json['recurring_income'],
    ),
    fixedCosts: OverviewTotal$Response._read_fixedCosts(json['fixed_costs']),
    incomeTransactions: OverviewTotal$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: OverviewTotal$Response._read_purchases(json['purchases']),
    debtRepaymentsReceived: OverviewTotal$Response._read_debtRepaymentsReceived(
      json['debt_repayments_received'],
    ),
    debtRepaymentsMade: OverviewTotal$Response._read_debtRepaymentsMade(
      json['debt_repayments_made'],
    ),
    balance: OverviewTotal$Response._read_balance(json['balance']),
    additionalProperties:
        OverviewTotal$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : OverviewTotal$Response._readExtras(
            OverviewTotal$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$OverviewTotal$ResponseToJson(
  OverviewTotal$Response instance,
) => <String, dynamic>{
  'salary': OverviewTotal$Response._write_salary(instance.salary),
  'recurring_income': OverviewTotal$Response._write_recurringIncome(
    instance.recurringIncome,
  ),
  'fixed_costs': OverviewTotal$Response._write_fixedCosts(instance.fixedCosts),
  'income_transactions': OverviewTotal$Response._write_incomeTransactions(
    instance.incomeTransactions,
  ),
  'purchases': OverviewTotal$Response._write_purchases(instance.purchases),
  'debt_repayments_received':
      OverviewTotal$Response._write_debtRepaymentsReceived(
        instance.debtRepaymentsReceived,
      ),
  'debt_repayments_made': OverviewTotal$Response._write_debtRepaymentsMade(
    instance.debtRepaymentsMade,
  ),
  'balance': OverviewTotal$Response._write_balance(instance.balance),
};
