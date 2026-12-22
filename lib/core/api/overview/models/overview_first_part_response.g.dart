// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_first_part_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OverviewFirstPart$Response _$OverviewFirstPart$ResponseFromJson(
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
  return OverviewFirstPart$Response(
    salary: OverviewFirstPart$Response._read_salary(json['salary']),
    recurringIncome: OverviewFirstPart$Response._read_recurringIncome(
      json['recurring_income'],
    ),
    fixedCosts: OverviewFirstPart$Response._read_fixedCosts(
      json['fixed_costs'],
    ),
    incomeTransactions: OverviewFirstPart$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: OverviewFirstPart$Response._read_purchases(json['purchases']),
    debtRepaymentsReceived:
        OverviewFirstPart$Response._read_debtRepaymentsReceived(
          json['debt_repayments_received'],
        ),
    debtRepaymentsMade: OverviewFirstPart$Response._read_debtRepaymentsMade(
      json['debt_repayments_made'],
    ),
    balance: OverviewFirstPart$Response._read_balance(json['balance']),
    additionalProperties:
        OverviewFirstPart$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : OverviewFirstPart$Response._readExtras(
            OverviewFirstPart$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$OverviewFirstPart$ResponseToJson(
  OverviewFirstPart$Response instance,
) => <String, dynamic>{
  'salary': OverviewFirstPart$Response._write_salary(instance.salary),
  'recurring_income': OverviewFirstPart$Response._write_recurringIncome(
    instance.recurringIncome,
  ),
  'fixed_costs': OverviewFirstPart$Response._write_fixedCosts(
    instance.fixedCosts,
  ),
  'income_transactions': OverviewFirstPart$Response._write_incomeTransactions(
    instance.incomeTransactions,
  ),
  'purchases': OverviewFirstPart$Response._write_purchases(instance.purchases),
  'debt_repayments_received':
      OverviewFirstPart$Response._write_debtRepaymentsReceived(
        instance.debtRepaymentsReceived,
      ),
  'debt_repayments_made': OverviewFirstPart$Response._write_debtRepaymentsMade(
    instance.debtRepaymentsMade,
  ),
  'balance': OverviewFirstPart$Response._write_balance(instance.balance),
};
