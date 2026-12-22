// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_month_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryMonthInputRequest _$SalaryMonthInputRequestFromJson(
  Map<String, dynamic> json,
) {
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
      'first_pay_day',
      'second_pay_day',
    ],
    disallowNullValues: const [
      'currency',
      'working_days_in_month',
      'working_hours_in_month',
      'extra_hours_hundredths',
      'tax_rate_basis_points',
      'payment_mode',
      'first_pay_day',
      'second_pay_day',
    ],
  );
  return SalaryMonthInputRequest(
    currency: SalaryMonthInputRequest._read_currency(json['currency']),
    baseSalary: SalaryMonthInputRequest._read_baseSalary(json['base_salary']),
    foodPerDay: SalaryMonthInputRequest._read_foodPerDay(json['food_per_day']),
    workingDaysInMonth: SalaryMonthInputRequest._read_workingDaysInMonth(
      json['working_days_in_month'],
    ),
    workingHoursInMonth: SalaryMonthInputRequest._read_workingHoursInMonth(
      json['working_hours_in_month'],
    ),
    extraHoursHundredths: SalaryMonthInputRequest._read_extraHoursHundredths(
      json['extra_hours_hundredths'],
    ),
    taxRateBasisPoints: SalaryMonthInputRequest._read_taxRateBasisPoints(
      json['tax_rate_basis_points'],
    ),
    paymentMode: SalaryMonthInputRequest._read_paymentMode(
      json['payment_mode'],
    ),
    workingDaysFirstHalf: SalaryMonthInputRequest._read_workingDaysFirstHalf(
      json['working_days_first_half'],
    ),
    firstPayDay: SalaryMonthInputRequest._read_firstPayDay(
      json['first_pay_day'],
    ),
    secondPayDay: SalaryMonthInputRequest._read_secondPayDay(
      json['second_pay_day'],
    ),
    additionalProperties:
        SalaryMonthInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : SalaryMonthInputRequest._readExtras(
            SalaryMonthInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SalaryMonthInputRequestToJson(
  SalaryMonthInputRequest instance,
) => <String, dynamic>{
  'currency': ?SalaryMonthInputRequest._write_currency(instance.currency),
  'base_salary': SalaryMonthInputRequest._write_baseSalary(instance.baseSalary),
  'food_per_day': SalaryMonthInputRequest._write_foodPerDay(
    instance.foodPerDay,
  ),
  'working_days_in_month': ?SalaryMonthInputRequest._write_workingDaysInMonth(
    instance.workingDaysInMonth,
  ),
  'working_hours_in_month': ?SalaryMonthInputRequest._write_workingHoursInMonth(
    instance.workingHoursInMonth,
  ),
  'extra_hours_hundredths':
      ?SalaryMonthInputRequest._write_extraHoursHundredths(
        instance.extraHoursHundredths,
      ),
  'tax_rate_basis_points': ?SalaryMonthInputRequest._write_taxRateBasisPoints(
    instance.taxRateBasisPoints,
  ),
  'payment_mode': ?SalaryMonthInputRequest._write_paymentMode(
    instance.paymentMode,
  ),
  'working_days_first_half':
      ?SalaryMonthInputRequest._write_workingDaysFirstHalf(
        instance.workingDaysFirstHalf,
      ),
  'first_pay_day': ?SalaryMonthInputRequest._write_firstPayDay(
    instance.firstPayDay,
  ),
  'second_pay_day': ?SalaryMonthInputRequest._write_secondPayDay(
    instance.secondPayDay,
  ),
};
