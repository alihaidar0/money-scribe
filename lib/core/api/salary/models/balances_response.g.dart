// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balances_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Balances$Response _$Balances$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['first', 'second', 'month']);
  return Balances$Response(
    first: Balances$Response._read_first(json['first']),
    second: Balances$Response._read_second(json['second']),
    month: Balances$Response._read_month(json['month']),
    additionalProperties:
        Balances$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Balances$Response._readExtras(
            Balances$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Balances$ResponseToJson(Balances$Response instance) =>
    <String, dynamic>{
      'first': Balances$Response._write_first(instance.first),
      'second': Balances$Response._write_second(instance.second),
      'month': Balances$Response._write_month(instance.month),
    };
