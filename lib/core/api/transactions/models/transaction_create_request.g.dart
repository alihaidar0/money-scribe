// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionCreateRequest _$TransactionCreateRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'kind',
      'amount',
      'currency',
      'date',
      'category_id',
      'account_id',
    ],
    disallowNullValues: const [
      'part',
      'kind',
      'currency',
      'date',
      'category_id',
      'account_id',
      'note',
    ],
  );
  return TransactionCreateRequest(
    part: TransactionCreateRequest._read_part(json['part']),
    partMonth: json['part_month'] as String?,
    kind: TransactionCreateRequest._read_kind(json['kind']),
    amount: TransactionCreateRequest._read_amount(json['amount']),
    currency: TransactionCreateRequest._read_currency(json['currency']),
    date: json['date'] as String,
    categoryId: json['category_id'] as String,
    accountId: json['account_id'] as String,
    note: TransactionCreateRequest._presentValue(json, 'note') == null
        ? ""
        : TransactionCreateRequest._read_note(
            TransactionCreateRequest._presentValue(json, 'note') as Object,
          ),
    additionalProperties:
        TransactionCreateRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : TransactionCreateRequest._readExtras(
            TransactionCreateRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$TransactionCreateRequestToJson(
  TransactionCreateRequest instance,
) => <String, dynamic>{
  'part': ?TransactionCreateRequest._write_part(instance.part),
  'part_month': ?instance.partMonth,
  'kind': ?TransactionCreateRequest._write_kind(instance.kind),
  'amount': TransactionCreateRequest._write_amount(instance.amount),
  'currency': ?TransactionCreateRequest._write_currency(instance.currency),
  'date': instance.date,
  'category_id': instance.categoryId,
  'account_id': instance.accountId,
  'note': ?TransactionCreateRequest._write_note(instance.note),
};
