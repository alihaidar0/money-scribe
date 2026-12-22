// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_month_balances_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryMonthBalances$Response _$SalaryMonthBalances$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, requiredKeys: const ['first', 'second', 'month']);
  return SalaryMonthBalances$Response(
    first: SalaryMonthBalances$Response._read_first(json['first']),
    second: SalaryMonthBalances$Response._read_second(json['second']),
    month: SalaryMonthBalances$Response._read_month(json['month']),
    additionalProperties:
        SalaryMonthBalances$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : SalaryMonthBalances$Response._readExtras(
            SalaryMonthBalances$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SalaryMonthBalances$ResponseToJson(
  SalaryMonthBalances$Response instance,
) => <String, dynamic>{
  'first': SalaryMonthBalances$Response._write_first(instance.first),
  'second': SalaryMonthBalances$Response._write_second(instance.second),
  'month': SalaryMonthBalances$Response._write_month(instance.month),
};
