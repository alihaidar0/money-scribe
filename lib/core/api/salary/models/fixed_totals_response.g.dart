// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_totals_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FixedTotals$Response _$FixedTotals$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['first', 'second'],
    disallowNullValues: const ['first', 'second'],
  );
  return FixedTotals$Response(
    first: FixedTotalsFirst$Response.fromJson(
      json['first'] as Map<String, dynamic>,
    ),
    second: FixedTotalsSecond$Response.fromJson(
      json['second'] as Map<String, dynamic>,
    ),
    additionalProperties:
        FixedTotals$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : FixedTotals$Response._readExtras(
            FixedTotals$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$FixedTotals$ResponseToJson(
  FixedTotals$Response instance,
) => <String, dynamic>{
  'first': instance.first.toJson(),
  'second': instance.second.toJson(),
};
