// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_month_import_row_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryMonthImportRowRequest _$SalaryMonthImportRowRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'row',
      'month',
      'currency',
      'base_salary',
      'food_per_day',
      'working_days_in_month',
      'working_hours_in_month',
      'extra_hours',
      'tax_rate',
      'payment_mode',
      'first_pay_day',
      'second_pay_day',
    ],
    disallowNullValues: const [
      'row',
      'month',
      'currency',
      'working_days_in_month',
      'working_hours_in_month',
      'extra_hours',
      'tax_rate',
      'payment_mode',
      'first_pay_day',
      'second_pay_day',
      'fixed_items',
    ],
  );
  return SalaryMonthImportRowRequest(
    row: SalaryMonthImportRowRequest._read_row(json['row']),
    month: json['month'] as String,
    currency: SalaryMonthImportRowRequest._read_currency(json['currency']),
    baseSalary: SalaryMonthImportRowRequest._read_baseSalary(
      json['base_salary'],
    ),
    foodPerDay: SalaryMonthImportRowRequest._read_foodPerDay(
      json['food_per_day'],
    ),
    workingDaysInMonth: SalaryMonthImportRowRequest._read_workingDaysInMonth(
      json['working_days_in_month'],
    ),
    workingHoursInMonth: SalaryMonthImportRowRequest._read_workingHoursInMonth(
      json['working_hours_in_month'],
    ),
    extraHours: json['extra_hours'] as String,
    taxRate: json['tax_rate'] as String,
    paymentMode: SalaryMonthImportRowRequest._read_paymentMode(
      json['payment_mode'],
    ),
    workingDaysFirstHalf:
        SalaryMonthImportRowRequest._read_workingDaysFirstHalf(
          json['working_days_first_half'],
        ),
    firstPayDay: SalaryMonthImportRowRequest._read_firstPayDay(
      json['first_pay_day'],
    ),
    secondPayDay: SalaryMonthImportRowRequest._read_secondPayDay(
      json['second_pay_day'],
    ),
    fixedItems: (json['fixed_items'] as List<dynamic>?)
        ?.map((e) => ImportFixedItemRequest.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        SalaryMonthImportRowRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : SalaryMonthImportRowRequest._readExtras(
            SalaryMonthImportRowRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SalaryMonthImportRowRequestToJson(
  SalaryMonthImportRowRequest instance,
) => <String, dynamic>{
  'row': ?SalaryMonthImportRowRequest._write_row(instance.row),
  'month': instance.month,
  'currency': ?SalaryMonthImportRowRequest._write_currency(instance.currency),
  'base_salary': SalaryMonthImportRowRequest._write_baseSalary(
    instance.baseSalary,
  ),
  'food_per_day': SalaryMonthImportRowRequest._write_foodPerDay(
    instance.foodPerDay,
  ),
  'working_days_in_month':
      ?SalaryMonthImportRowRequest._write_workingDaysInMonth(
        instance.workingDaysInMonth,
      ),
  'working_hours_in_month':
      ?SalaryMonthImportRowRequest._write_workingHoursInMonth(
        instance.workingHoursInMonth,
      ),
  'extra_hours': instance.extraHours,
  'tax_rate': instance.taxRate,
  'payment_mode': ?SalaryMonthImportRowRequest._write_paymentMode(
    instance.paymentMode,
  ),
  'working_days_first_half':
      ?SalaryMonthImportRowRequest._write_workingDaysFirstHalf(
        instance.workingDaysFirstHalf,
      ),
  'first_pay_day': ?SalaryMonthImportRowRequest._write_firstPayDay(
    instance.firstPayDay,
  ),
  'second_pay_day': ?SalaryMonthImportRowRequest._write_secondPayDay(
    instance.secondPayDay,
  ),
  'fixed_items': ?instance.fixedItems?.map((e) => e.toJson()).toList(),
};
