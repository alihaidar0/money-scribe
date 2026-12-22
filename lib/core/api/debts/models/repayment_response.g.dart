// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repayment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Repayment$Response _$Repayment$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'amount',
      'date',
      'version',
      'created_at',
      'updated_at',
    ],
    disallowNullValues: const [
      'id',
      'date',
      'version',
      'created_at',
      'updated_at',
    ],
  );
  return Repayment$Response(
    id: json['id'] as String,
    amount: Repayment$Response._read_amount(json['amount']),
    date: json['date'] as String,
    version: Repayment$Response._read_version(json['version']),
    createdAt: Repayment$Response._read_createdAt(json['created_at']),
    updatedAt: Repayment$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        Repayment$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Repayment$Response._readExtras(
            Repayment$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Repayment$ResponseToJson(Repayment$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': Repayment$Response._write_amount(instance.amount),
      'date': instance.date,
      'version': ?Repayment$Response._write_version(instance.version),
      'created_at': ?Repayment$Response._write_createdAt(instance.createdAt),
      'updated_at': ?Repayment$Response._write_updatedAt(instance.updatedAt),
    };
