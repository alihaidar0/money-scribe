// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debt_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Debt$Response _$Debt$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'direction',
      'person',
      'amount',
      'currency',
      'start_date',
      'due_date',
      'note',
      'repaid',
      'remaining',
      'status',
      'repayments',
      'version',
      'created_at',
      'updated_at',
    ],
    disallowNullValues: const [
      'id',
      'person',
      'start_date',
      'note',
      'repayments',
      'version',
      'created_at',
      'updated_at',
    ],
  );
  return Debt$Response(
    id: json['id'] as String,
    direction: Debt$Response._read_direction(json['direction']),
    person: json['person'] as String,
    amount: Debt$Response._read_amount(json['amount']),
    currency: Debt$Response._read_currency(json['currency']),
    startDate: json['start_date'] as String,
    dueDate: json['due_date'] as String?,
    note: json['note'] as String,
    repaid: Debt$Response._read_repaid(json['repaid']),
    remaining: Debt$Response._read_remaining(json['remaining']),
    status: Debt$Response._read_status(json['status']),
    repayments: (json['repayments'] as List<dynamic>)
        .map((e) => Repayment$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    version: Debt$Response._read_version(json['version']),
    createdAt: Debt$Response._read_createdAt(json['created_at']),
    updatedAt: Debt$Response._read_updatedAt(json['updated_at']),
    additionalProperties:
        Debt$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : Debt$Response._readExtras(
            Debt$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$Debt$ResponseToJson(Debt$Response instance) =>
    <String, dynamic>{
      'id': instance.id,
      'direction': Debt$Response._write_direction(instance.direction),
      'person': instance.person,
      'amount': Debt$Response._write_amount(instance.amount),
      'currency': Debt$Response._write_currency(instance.currency),
      'start_date': instance.startDate,
      'due_date': instance.dueDate,
      'note': instance.note,
      'repaid': Debt$Response._write_repaid(instance.repaid),
      'remaining': Debt$Response._write_remaining(instance.remaining),
      'status': Debt$Response._write_status(instance.status),
      'repayments': instance.repayments.map((e) => e.toJson()).toList(),
      'version': ?Debt$Response._write_version(instance.version),
      'created_at': ?Debt$Response._write_createdAt(instance.createdAt),
      'updated_at': ?Debt$Response._write_updatedAt(instance.updatedAt),
    };
