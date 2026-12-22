// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_debts_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrencyDebts$Response _$CurrencyDebts$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'currency',
      'owed_to_you',
      'you_owe',
      'overdue',
      'open',
    ],
    disallowNullValues: const ['overdue', 'open'],
  );
  return CurrencyDebts$Response(
    currency: CurrencyDebts$Response._read_currency(json['currency']),
    owedToYou: CurrencyDebts$Response._read_owedToYou(json['owed_to_you']),
    youOwe: CurrencyDebts$Response._read_youOwe(json['you_owe']),
    overdue: (json['overdue'] as List<dynamic>)
        .map((e) => DebtLine$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    open: (json['open'] as List<dynamic>)
        .map((e) => DebtLine$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        CurrencyDebts$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : CurrencyDebts$Response._readExtras(
            CurrencyDebts$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CurrencyDebts$ResponseToJson(
  CurrencyDebts$Response instance,
) => <String, dynamic>{
  'currency': CurrencyDebts$Response._write_currency(instance.currency),
  'owed_to_you': CurrencyDebts$Response._write_owedToYou(instance.owedToYou),
  'you_owe': CurrencyDebts$Response._write_youOwe(instance.youOwe),
  'overdue': instance.overdue.map((e) => e.toJson()).toList(),
  'open': instance.open.map((e) => e.toJson()).toList(),
};
