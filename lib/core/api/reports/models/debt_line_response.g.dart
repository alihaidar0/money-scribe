// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debt_line_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DebtLine$Response _$DebtLine$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'person',
      'direction',
      'remaining',
      'status',
      'due_date',
    ],
    disallowNullValues: const ['id', 'person'],
  );
  return DebtLine$Response(
    id: json['id'] as String,
    person: json['person'] as String,
    direction: DebtLine$Response._read_direction(json['direction']),
    remaining: DebtLine$Response._read_remaining(json['remaining']),
    status: DebtLine$Response._read_status(json['status']),
    dueDate: json['due_date'] as String?,
    additionalProperties:
        DebtLine$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : DebtLine$Response._readExtras(
            DebtLine$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DebtLine$ResponseToJson(DebtLine$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'person': instance.person,
      'direction': DebtLine$Response._write_direction(instance.direction),
      'remaining': DebtLine$Response._write_remaining(instance.remaining),
      'status': DebtLine$Response._write_status(instance.status),
      'due_date': instance.dueDate,
    };
