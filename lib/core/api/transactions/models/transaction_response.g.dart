// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Transaction$Response _$Transaction$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'kind',
      'amount',
      'currency',
      'date',
      'category_id',
      'account_id',
      'note',
      'part',
      'part_month',
      'version',
      'created_at',
      'updated_at',
    ],
    disallowNullValues: const [
      'id',
      'date',
      'category_id',
      'account_id',
      'note',
      'version',
      'created_at',
      'updated_at',
    ],
  );
  return Transaction$Response(
    id: json['id'] as String,
    kind: Transaction$Response._read_kind(json['kind']),
    amount: Transaction$Response._read_amount(json['amount']),
    currency: Transaction$Response._read_currency(json['currency']),
    date: json['date'] as String,
    categoryId: json['category_id'] as String,
    accountId: json['account_id'] as String,
    note: json['note'] as String,
    part: Transaction$Response._read_part(json['part']),
    partMonth: json['part_month'] as String?,
    version: Transaction$Response._read_version(json['version']),
    createdAt: Transaction$Response._read_createdAt(json['created_at']),
    updatedAt: Transaction$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        Transaction$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Transaction$Response._readExtras(
            Transaction$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Transaction$ResponseToJson(
  Transaction$Response instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': Transaction$Response._write_kind(instance.kind),
  'amount': Transaction$Response._write_amount(instance.amount),
  'currency': Transaction$Response._write_currency(instance.currency),
  'date': instance.date,
  'category_id': instance.categoryId,
  'account_id': instance.accountId,
  'note': instance.note,
  'part': Transaction$Response._write_part(instance.part),
  'part_month': instance.partMonth,
  'version': ?Transaction$Response._write_version(instance.version),
  'created_at': ?Transaction$Response._write_createdAt(instance.createdAt),
  'updated_at': ?Transaction$Response._write_updatedAt(instance.updatedAt),
};
