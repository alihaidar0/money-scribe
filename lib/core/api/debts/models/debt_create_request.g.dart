// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debt_create_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DebtCreateRequest _$DebtCreateRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'direction',
      'person',
      'amount',
      'currency',
      'start_date',
    ],
    disallowNullValues: const [
      'direction',
      'person',
      'currency',
      'start_date',
      'note',
    ],
  );
  return DebtCreateRequest(
    direction: DebtCreateRequest._read_direction(json['direction']),
    person: json['person'] as String,
    amount: DebtCreateRequest._read_amount(json['amount']),
    currency: DebtCreateRequest._read_currency(json['currency']),
    startDate: json['start_date'] as String,
    dueDate: json['due_date'] as String?,
    note: DebtCreateRequest._presentValue(json, 'note') == null
        ? ""
        : DebtCreateRequest._read_note(
            DebtCreateRequest._presentValue(json, 'note') as Object,
          ),
    additionalProperties:
        DebtCreateRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : DebtCreateRequest._readExtras(
            DebtCreateRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DebtCreateRequestToJson(DebtCreateRequest instance) =>
    <String, dynamic>{
      'direction': ?DebtCreateRequest._write_direction(instance.direction),
      'person': instance.person,
      'amount': DebtCreateRequest._write_amount(instance.amount),
      'currency': ?DebtCreateRequest._write_currency(instance.currency),
      'start_date': instance.startDate,
      'due_date': ?instance.dueDate,
      'note': ?DebtCreateRequest._write_note(instance.note),
    };
