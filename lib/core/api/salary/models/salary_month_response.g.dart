// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_month_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryMonth$Response _$SalaryMonth$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'month',
      'currency',
      'base_salary',
      'food_per_day',
      'working_days_in_month',
      'working_hours_in_month',
      'extra_hours_hundredths',
      'tax_rate_basis_points',
      'payment_mode',
      'working_days_first_half',
      'first_pay_day',
      'second_pay_day',
      'calculation_version',
      'results',
      'payments',
      'fixed_items',
      'fixed_totals',
      'balances',
      'version',
      'created_at',
      'updated_at',
    ],
    disallowNullValues: const [
      'id',
      'month',
      'working_days_in_month',
      'working_hours_in_month',
      'extra_hours_hundredths',
      'tax_rate_basis_points',
      'first_pay_day',
      'second_pay_day',
      'calculation_version',
      'results',
      'payments',
      'fixed_items',
      'fixed_totals',
      'balances',
      'version',
      'created_at',
      'updated_at',
    ],
  );
  return SalaryMonth$Response(
    id: json['id'] as String,
    month: json['month'] as String,
    currency: SalaryMonth$Response._read_currency(json['currency']),
    baseSalary: SalaryMonth$Response._read_baseSalary(json['base_salary']),
    foodPerDay: SalaryMonth$Response._read_foodPerDay(json['food_per_day']),
    workingDaysInMonth: SalaryMonth$Response._read_workingDaysInMonth(
      json['working_days_in_month'],
    ),
    workingHoursInMonth: SalaryMonth$Response._read_workingHoursInMonth(
      json['working_hours_in_month'],
    ),
    extraHoursHundredths: SalaryMonth$Response._read_extraHoursHundredths(
      json['extra_hours_hundredths'],
    ),
    taxRateBasisPoints: SalaryMonth$Response._read_taxRateBasisPoints(
      json['tax_rate_basis_points'],
    ),
    paymentMode: SalaryMonth$Response._read_paymentMode(json['payment_mode']),
    workingDaysFirstHalf: SalaryMonth$Response._read_workingDaysFirstHalf(
      json['working_days_first_half'],
    ),
    firstPayDay: SalaryMonth$Response._read_firstPayDay(json['first_pay_day']),
    secondPayDay: SalaryMonth$Response._read_secondPayDay(
      json['second_pay_day'],
    ),
    calculationVersion: SalaryMonth$Response._read_calculationVersion(
      json['calculation_version'],
    ),
    results: SalaryMonthResults$Response.fromJson(
      json['results'] as Map<String, dynamic>,
    ),
    payments: (json['payments'] as List<dynamic>)
        .map((e) => Payment$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    fixedItems: (json['fixed_items'] as List<dynamic>)
        .map((e) => FixedItem$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    fixedTotals: SalaryMonthFixedTotals$Response.fromJson(
      json['fixed_totals'] as Map<String, dynamic>,
    ),
    balances: SalaryMonthBalances$Response.fromJson(
      json['balances'] as Map<String, dynamic>,
    ),
    version: SalaryMonth$Response._read_version(json['version']),
    createdAt: SalaryMonth$Response._read_createdAt(json['created_at']),
    updatedAt: SalaryMonth$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        SalaryMonth$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : SalaryMonth$Response._readExtras(
            SalaryMonth$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SalaryMonth$ResponseToJson(
  SalaryMonth$Response instance,
) => <String, dynamic>{
  'id': instance.id,
  'month': instance.month,
  'currency': SalaryMonth$Response._write_currency(instance.currency),
  'base_salary': SalaryMonth$Response._write_baseSalary(instance.baseSalary),
  'food_per_day': SalaryMonth$Response._write_foodPerDay(instance.foodPerDay),
  'working_days_in_month': ?SalaryMonth$Response._write_workingDaysInMonth(
    instance.workingDaysInMonth,
  ),
  'working_hours_in_month': ?SalaryMonth$Response._write_workingHoursInMonth(
    instance.workingHoursInMonth,
  ),
  'extra_hours_hundredths': ?SalaryMonth$Response._write_extraHoursHundredths(
    instance.extraHoursHundredths,
  ),
  'tax_rate_basis_points': ?SalaryMonth$Response._write_taxRateBasisPoints(
    instance.taxRateBasisPoints,
  ),
  'payment_mode': SalaryMonth$Response._write_paymentMode(instance.paymentMode),
  'working_days_first_half': SalaryMonth$Response._write_workingDaysFirstHalf(
    instance.workingDaysFirstHalf,
  ),
  'first_pay_day': ?SalaryMonth$Response._write_firstPayDay(
    instance.firstPayDay,
  ),
  'second_pay_day': ?SalaryMonth$Response._write_secondPayDay(
    instance.secondPayDay,
  ),
  'calculation_version': ?SalaryMonth$Response._write_calculationVersion(
    instance.calculationVersion,
  ),
  'results': instance.results.toJson(),
  'payments': instance.payments.map((e) => e.toJson()).toList(),
  'fixed_items': instance.fixedItems.map((e) => e.toJson()).toList(),
  'fixed_totals': instance.fixedTotals.toJson(),
  'balances': instance.balances.toJson(),
  'version': ?SalaryMonth$Response._write_version(instance.version),
  'created_at': ?SalaryMonth$Response._write_createdAt(instance.createdAt),
  'updated_at': ?SalaryMonth$Response._write_updatedAt(instance.updatedAt),
};
