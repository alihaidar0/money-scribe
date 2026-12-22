// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'results_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Results$Response _$Results$ResponseFromJson(Map<String, dynamic> json) {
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
  return Results$Response(
    foodAllowance: Results$Response._read_foodAllowance(json['food_allowance']),
    extraHoursPay: Results$Response._read_extraHoursPay(
      json['extra_hours_pay'],
    ),
    incomeBeforeTax: Results$Response._read_incomeBeforeTax(
      json['income_before_tax'],
    ),
    tax: Results$Response._read_tax(json['tax']),
    totalAfterTax: Results$Response._read_totalAfterTax(
      json['total_after_tax'],
    ),
    additionalProperties:
        Results$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Results$Response._readExtras(
            Results$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Results$ResponseToJson(Results$Response instance) =>
    <String, dynamic>{
      'food_allowance': Results$Response._write_foodAllowance(
        instance.foodAllowance,
      ),
      'extra_hours_pay': Results$Response._write_extraHoursPay(
        instance.extraHoursPay,
      ),
      'income_before_tax': Results$Response._write_incomeBeforeTax(
        instance.incomeBeforeTax,
      ),
      'tax': Results$Response._write_tax(instance.tax),
      'total_after_tax': Results$Response._write_totalAfterTax(
        instance.totalAfterTax,
      ),
    };
