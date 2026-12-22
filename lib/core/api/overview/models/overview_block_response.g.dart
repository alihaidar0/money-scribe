// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_block_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OverviewBlock$Response _$OverviewBlock$ResponseFromJson(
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
  return OverviewBlock$Response(
    salary: OverviewBlock$Response._read_salary(json['salary']),
    recurringIncome: OverviewBlock$Response._read_recurringIncome(
      json['recurring_income'],
    ),
    fixedCosts: OverviewBlock$Response._read_fixedCosts(json['fixed_costs']),
    incomeTransactions: OverviewBlock$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: OverviewBlock$Response._read_purchases(json['purchases']),
    debtRepaymentsReceived: OverviewBlock$Response._read_debtRepaymentsReceived(
      json['debt_repayments_received'],
    ),
    debtRepaymentsMade: OverviewBlock$Response._read_debtRepaymentsMade(
      json['debt_repayments_made'],
    ),
    balance: OverviewBlock$Response._read_balance(json['balance']),
    additionalProperties:
        OverviewBlock$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : OverviewBlock$Response._readExtras(
            OverviewBlock$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$OverviewBlock$ResponseToJson(
  OverviewBlock$Response instance,
) => <String, dynamic>{
  'salary': OverviewBlock$Response._write_salary(instance.salary),
  'recurring_income': OverviewBlock$Response._write_recurringIncome(
    instance.recurringIncome,
  ),
  'fixed_costs': OverviewBlock$Response._write_fixedCosts(instance.fixedCosts),
  'income_transactions': OverviewBlock$Response._write_incomeTransactions(
    instance.incomeTransactions,
  ),
  'purchases': OverviewBlock$Response._write_purchases(instance.purchases),
  'debt_repayments_received':
      OverviewBlock$Response._write_debtRepaymentsReceived(
        instance.debtRepaymentsReceived,
      ),
  'debt_repayments_made': OverviewBlock$Response._write_debtRepaymentsMade(
    instance.debtRepaymentsMade,
  ),
  'balance': OverviewBlock$Response._write_balance(instance.balance),
};
