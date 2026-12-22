// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debt_import_row_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DebtImportRowRequest _$DebtImportRowRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'row',
      'direction',
      'person',
      'amount',
      'currency',
      'start_date',
    ],
    disallowNullValues: const [
      'row',
      'direction',
      'person',
      'currency',
      'start_date',
      'note',
      'repayments',
    ],
  );
  return DebtImportRowRequest(
    row: DebtImportRowRequest._read_row(json['row']),
    direction: DebtImportRowRequest._read_direction(json['direction']),
    person: json['person'] as String,
    amount: DebtImportRowRequest._read_amount(json['amount']),
    currency: DebtImportRowRequest._read_currency(json['currency']),
    startDate: json['start_date'] as String,
    dueDate: json['due_date'] as String?,
    note: DebtImportRowRequest._presentValue(json, 'note') == null
        ? ""
        : DebtImportRowRequest._read_note(
            DebtImportRowRequest._presentValue(json, 'note') as Object,
          ),
    repayments: (json['repayments'] as List<dynamic>?)
        ?.map((e) => ImportRepaymentRequest.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        DebtImportRowRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : DebtImportRowRequest._readExtras(
            DebtImportRowRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DebtImportRowRequestToJson(
  DebtImportRowRequest instance,
) => <String, dynamic>{
  'row': ?DebtImportRowRequest._write_row(instance.row),
  'direction': ?DebtImportRowRequest._write_direction(instance.direction),
  'person': instance.person,
  'amount': DebtImportRowRequest._write_amount(instance.amount),
  'currency': ?DebtImportRowRequest._write_currency(instance.currency),
  'start_date': instance.startDate,
  'due_date': ?instance.dueDate,
  'note': ?DebtImportRowRequest._write_note(instance.note),
  'repayments': ?instance.repayments?.map((e) => e.toJson()).toList(),
};
