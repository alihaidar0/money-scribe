// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_month_results_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryMonthResults$Response _$SalaryMonthResults$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'food_allowance',
      'extra_hours_pay',
      'income_before_tax',
      'tax',
      'total_after_tax',
    ],
  );
  return SalaryMonthResults$Response(
    foodAllowance: SalaryMonthResults$Response._read_foodAllowance(
      json['food_allowance'],
    ),
    extraHoursPay: SalaryMonthResults$Response._read_extraHoursPay(
      json['extra_hours_pay'],
    ),
    incomeBeforeTax: SalaryMonthResults$Response._read_incomeBeforeTax(
      json['income_before_tax'],
    ),
    tax: SalaryMonthResults$Response._read_tax(json['tax']),
    totalAfterTax: SalaryMonthResults$Response._read_totalAfterTax(
      json['total_after_tax'],
    ),
    additionalProperties:
        SalaryMonthResults$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : SalaryMonthResults$Response._readExtras(
            SalaryMonthResults$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SalaryMonthResults$ResponseToJson(
  SalaryMonthResults$Response instance,
) => <String, dynamic>{
  'food_allowance': SalaryMonthResults$Response._write_foodAllowance(
    instance.foodAllowance,
  ),
  'extra_hours_pay': SalaryMonthResults$Response._write_extraHoursPay(
    instance.extraHoursPay,
  ),
  'income_before_tax': SalaryMonthResults$Response._write_incomeBeforeTax(
    instance.incomeBeforeTax,
  ),
  'tax': SalaryMonthResults$Response._write_tax(instance.tax),
  'total_after_tax': SalaryMonthResults$Response._write_totalAfterTax(
    instance.totalAfterTax,
  ),
};
