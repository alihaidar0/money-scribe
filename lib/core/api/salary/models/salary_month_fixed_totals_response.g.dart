// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salary_month_fixed_totals_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalaryMonthFixedTotals$Response _$SalaryMonthFixedTotals$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['first', 'second'],
    disallowNullValues: const ['first', 'second'],
  );
  return SalaryMonthFixedTotals$Response(
    first: FixedTotalsFirst$Response.fromJson(
      json['first'] as Map<String, dynamic>,
    ),
    second: FixedTotalsSecond$Response.fromJson(
      json['second'] as Map<String, dynamic>,
    ),
    additionalProperties:
        SalaryMonthFixedTotals$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : SalaryMonthFixedTotals$Response._readExtras(
            SalaryMonthFixedTotals$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$SalaryMonthFixedTotals$ResponseToJson(
  SalaryMonthFixedTotals$Response instance,
) => <String, dynamic>{
  'first': instance.first.toJson(),
  'second': instance.second.toJson(),
};
