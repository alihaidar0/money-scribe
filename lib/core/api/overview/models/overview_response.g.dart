// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Overview$Response _$Overview$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'month',
      'currency',
      'has_data',
      'currencies',
      'total',
      'first_part',
      'second_part',
    ],
    disallowNullValues: const [
      'month',
      'has_data',
      'currencies',
      'total',
      'first_part',
      'second_part',
    ],
  );
  return Overview$Response(
    month: json['month'] as String,
    currency: Overview$Response._read_currency(json['currency']),
    hasData: json['has_data'] as bool,
    currencies: Overview$Response._read_currencies(json['currencies']),
    total: OverviewTotal$Response.fromJson(
      json['total'] as Map<String, dynamic>,
    ),
    firstPart: OverviewFirstPart$Response.fromJson(
      json['first_part'] as Map<String, dynamic>,
    ),
    secondPart: OverviewSecondPart$Response.fromJson(
      json['second_part'] as Map<String, dynamic>,
    ),
    additionalProperties:
        Overview$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Overview$Response._readExtras(
            Overview$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Overview$ResponseToJson(Overview$Response instance) =>
    <String, dynamic>{
      'month': instance.month,
      'currency': Overview$Response._write_currency(instance.currency),
      'has_data': instance.hasData,
      'currencies': ?Overview$Response._write_currencies(instance.currencies),
      'total': instance.total.toJson(),
      'first_part': instance.firstPart.toJson(),
      'second_part': instance.secondPart.toJson(),
    };
