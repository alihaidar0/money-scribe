// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debts_report_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DebtsReport$Response _$DebtsReport$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['has_data', 'by_currency'],
    disallowNullValues: const ['has_data', 'by_currency'],
  );
  return DebtsReport$Response(
    hasData: json['has_data'] as bool,
    byCurrency: (json['by_currency'] as List<dynamic>)
        .map((e) => CurrencyDebts$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        DebtsReport$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : DebtsReport$Response._readExtras(
            DebtsReport$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DebtsReport$ResponseToJson(
  DebtsReport$Response instance,
) => <String, dynamic>{
  'has_data': instance.hasData,
  'by_currency': instance.byCurrency.map((e) => e.toJson()).toList(),
};
