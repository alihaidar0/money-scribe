// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_import_row_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionImportRowRequest _$TransactionImportRowRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'row',
      'date',
      'kind',
      'amount',
      'currency',
      'account_name',
    ],
    disallowNullValues: const [
      'row',
      'date',
      'kind',
      'currency',
      'category_key',
      'category_name',
      'account_name',
      'note',
    ],
  );
  return TransactionImportRowRequest(
    row: TransactionImportRowRequest._read_row(json['row']),
    date: json['date'] as String,
    kind: TransactionImportRowRequest._read_kind(json['kind']),
    amount: TransactionImportRowRequest._read_amount(json['amount']),
    currency: TransactionImportRowRequest._read_currency(json['currency']),
    categoryKey: json['category_key'] as String?,
    categoryName: json['category_name'] as String?,
    accountName: json['account_name'] as String,
    note: TransactionImportRowRequest._presentValue(json, 'note') == null
        ? ""
        : TransactionImportRowRequest._read_note(
            TransactionImportRowRequest._presentValue(json, 'note') as Object,
          ),
    additionalProperties:
        TransactionImportRowRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : TransactionImportRowRequest._readExtras(
            TransactionImportRowRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$TransactionImportRowRequestToJson(
  TransactionImportRowRequest instance,
) => <String, dynamic>{
  'row': ?TransactionImportRowRequest._write_row(instance.row),
  'date': instance.date,
  'kind': ?TransactionImportRowRequest._write_kind(instance.kind),
  'amount': TransactionImportRowRequest._write_amount(instance.amount),
  'currency': ?TransactionImportRowRequest._write_currency(instance.currency),
  'category_key': ?instance.categoryKey,
  'category_name': ?instance.categoryName,
  'account_name': instance.accountName,
  'note': ?TransactionImportRowRequest._write_note(instance.note),
};
