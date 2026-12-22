// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_total_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DayTotal$Response _$DayTotal$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['date', 'totals'],
    disallowNullValues: const ['date', 'totals'],
  );
  return DayTotal$Response(
    date: json['date'] as String,
    totals: (json['totals'] as List<dynamic>)
        .map((e) => CurrencyTotal$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        DayTotal$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : DayTotal$Response._readExtras(
            DayTotal$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DayTotal$ResponseToJson(DayTotal$Response instance) =>
    <String, dynamic>{
      'date': instance.date,
      'totals': instance.totals.map((e) => e.toJson()).toList(),
    };
