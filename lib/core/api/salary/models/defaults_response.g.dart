// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'defaults_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Defaults$Response _$Defaults$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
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
    ],
    disallowNullValues: const [
      'extra_hours_hundredths',
      'tax_rate_basis_points',
      'first_pay_day',
      'second_pay_day',
    ],
  );
  return Defaults$Response(
    currency: Defaults$Response._read_currency(json['currency']),
    baseSalary: Defaults$Response._read_baseSalary(json['base_salary']),
    foodPerDay: Defaults$Response._read_foodPerDay(json['food_per_day']),
    workingDaysInMonth: Defaults$Response._read_workingDaysInMonth(
      json['working_days_in_month'],
    ),
    workingHoursInMonth: Defaults$Response._read_workingHoursInMonth(
      json['working_hours_in_month'],
    ),
    extraHoursHundredths: Defaults$Response._read_extraHoursHundredths(
      json['extra_hours_hundredths'],
    ),
    taxRateBasisPoints: Defaults$Response._read_taxRateBasisPoints(
      json['tax_rate_basis_points'],
    ),
    paymentMode: Defaults$Response._read_paymentMode(json['payment_mode']),
    workingDaysFirstHalf: Defaults$Response._read_workingDaysFirstHalf(
      json['working_days_first_half'],
    ),
    firstPayDay: Defaults$Response._read_firstPayDay(json['first_pay_day']),
    secondPayDay: Defaults$Response._read_secondPayDay(json['second_pay_day']),
    additionalProperties:
        Defaults$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Defaults$Response._readExtras(
            Defaults$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Defaults$ResponseToJson(
  Defaults$Response instance,
) => <String, dynamic>{
  'currency': Defaults$Response._write_currency(instance.currency),
  'base_salary': Defaults$Response._write_baseSalary(instance.baseSalary),
  'food_per_day': Defaults$Response._write_foodPerDay(instance.foodPerDay),
  'working_days_in_month': Defaults$Response._write_workingDaysInMonth(
    instance.workingDaysInMonth,
  ),
  'working_hours_in_month': Defaults$Response._write_workingHoursInMonth(
    instance.workingHoursInMonth,
  ),
  'extra_hours_hundredths': ?Defaults$Response._write_extraHoursHundredths(
    instance.extraHoursHundredths,
  ),
  'tax_rate_basis_points': ?Defaults$Response._write_taxRateBasisPoints(
    instance.taxRateBasisPoints,
  ),
  'payment_mode': Defaults$Response._write_paymentMode(instance.paymentMode),
  'working_days_first_half': Defaults$Response._write_workingDaysFirstHalf(
    instance.workingDaysFirstHalf,
  ),
  'first_pay_day': ?Defaults$Response._write_firstPayDay(instance.firstPayDay),
  'second_pay_day': ?Defaults$Response._write_secondPayDay(
    instance.secondPayDay,
  ),
};
