// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Payment$Response _$Payment$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['part', 'amount']);
  return Payment$Response(
    part: Payment$Response._read_part(json['part']),
    amount: Payment$Response._read_amount(json['amount']),
    additionalProperties:
        Payment$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Payment$Response._readExtras(
            Payment$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Payment$ResponseToJson(Payment$Response instance) =>
    <String, dynamic>{
      'part': Payment$Response._write_part(instance.part),
      'amount': Payment$Response._write_amount(instance.amount),
    };
