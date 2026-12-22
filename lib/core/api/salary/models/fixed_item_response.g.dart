// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_item_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FixedItem$Response _$FixedItem$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'name',
      'amount',
      'currency',
      'kind',
      'part',
      'day',
      'version',
      'created_at',
      'updated_at',
    ],
    disallowNullValues: const [
      'id',
      'name',
      'version',
      'created_at',
      'updated_at',
    ],
  );
  return FixedItem$Response(
    id: json['id'] as String,
    name: json['name'] as String,
    amount: FixedItem$Response._read_amount(json['amount']),
    currency: FixedItem$Response._read_currency(json['currency']),
    kind: FixedItem$Response._read_kind(json['kind']),
    part: FixedItem$Response._read_part(json['part']),
    day: FixedItem$Response._read_day(json['day']),
    version: FixedItem$Response._read_version(json['version']),
    createdAt: FixedItem$Response._read_createdAt(json['created_at']),
    updatedAt: FixedItem$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        FixedItem$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : FixedItem$Response._readExtras(
            FixedItem$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$FixedItem$ResponseToJson(FixedItem$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'amount': FixedItem$Response._write_amount(instance.amount),
      'currency': FixedItem$Response._write_currency(instance.currency),
      'kind': FixedItem$Response._write_kind(instance.kind),
      'part': FixedItem$Response._write_part(instance.part),
      'day': FixedItem$Response._write_day(instance.day),
      'version': ?FixedItem$Response._write_version(instance.version),
      'created_at': ?FixedItem$Response._write_createdAt(instance.createdAt),
      'updated_at': ?FixedItem$Response._write_updatedAt(instance.updatedAt),
    };
