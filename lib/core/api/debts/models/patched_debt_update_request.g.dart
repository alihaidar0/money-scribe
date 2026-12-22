// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_debt_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedDebtUpdateRequest _$PatchedDebtUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    disallowNullValues: const ['direction', 'person', 'start_date', 'note'],
  );
  return PatchedDebtUpdateRequest(
    direction: PatchedDebtUpdateRequest._read_direction(json['direction']),
    person: json['person'] as String?,
    amount: !json.containsKey('amount')
        ? null
        : PatchedDebtUpdateRequest._read_amount(json['amount']),
    startDate: json['start_date'] as String?,
    dueDate: json['due_date'] as String?,
    note: json['note'] as String?,
    additionalProperties:
        PatchedDebtUpdateRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : PatchedDebtUpdateRequest._readExtras(
            PatchedDebtUpdateRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedDebtUpdateRequestToJson(
  PatchedDebtUpdateRequest instance,
) => <String, dynamic>{
  'direction': ?PatchedDebtUpdateRequest._write_direction(instance.direction),
  'person': ?instance.person,
  if (instance.amount case final $value?)
    'amount': PatchedDebtUpdateRequest._write_amount($value),
  'start_date': ?instance.startDate,
  'due_date': ?instance.dueDate,
  'note': ?instance.note,
};
