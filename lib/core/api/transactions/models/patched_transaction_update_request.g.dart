// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_transaction_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedTransactionUpdateRequest _$PatchedTransactionUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    disallowNullValues: const [
      'part',
      'kind',
      'date',
      'category_id',
      'account_id',
      'note',
    ],
  );
  return PatchedTransactionUpdateRequest(
    part: PatchedTransactionUpdateRequest._read_part(json['part']),
    partMonth: json['part_month'] as String?,
    kind: PatchedTransactionUpdateRequest._read_kind(json['kind']),
    amount: !json.containsKey('amount')
        ? null
        : PatchedTransactionUpdateRequest._read_amount(json['amount']),
    date: json['date'] as String?,
    categoryId: json['category_id'] as String?,
    accountId: json['account_id'] as String?,
    note: json['note'] as String?,
    additionalProperties:
        PatchedTransactionUpdateRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PatchedTransactionUpdateRequest._readExtras(
            PatchedTransactionUpdateRequest._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PatchedTransactionUpdateRequestToJson(
  PatchedTransactionUpdateRequest instance,
) => <String, dynamic>{
  'part': ?PatchedTransactionUpdateRequest._write_part(instance.part),
  'part_month': ?instance.partMonth,
  'kind': ?PatchedTransactionUpdateRequest._write_kind(instance.kind),
  if (instance.amount case final $value?)
    'amount': PatchedTransactionUpdateRequest._write_amount($value),
  'date': ?instance.date,
  'category_id': ?instance.categoryId,
  'account_id': ?instance.accountId,
  'note': ?instance.note,
};
