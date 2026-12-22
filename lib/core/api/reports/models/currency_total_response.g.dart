// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_total_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrencyTotal$Response _$CurrencyTotal$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, requiredKeys: const ['currency', 'total']);
  return CurrencyTotal$Response(
    currency: CurrencyTotal$Response._read_currency(json['currency']),
    total: CurrencyTotal$Response._read_total(json['total']),
    additionalProperties:
        CurrencyTotal$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : CurrencyTotal$Response._readExtras(
            CurrencyTotal$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CurrencyTotal$ResponseToJson(
  CurrencyTotal$Response instance,
) => <String, dynamic>{
  'currency': CurrencyTotal$Response._write_currency(instance.currency),
  'total': CurrencyTotal$Response._write_total(instance.total),
};
