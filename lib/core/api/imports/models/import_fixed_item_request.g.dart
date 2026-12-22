// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_fixed_item_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImportFixedItemRequest _$ImportFixedItemRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['name', 'amount', 'kind'],
    disallowNullValues: const ['name', 'kind', 'part'],
  );
  return ImportFixedItemRequest(
    name: json['name'] as String,
    amount: ImportFixedItemRequest._read_amount(json['amount']),
    kind: ImportFixedItemRequest._read_kind(json['kind']),
    part: ImportFixedItemRequest._read_part(json['part']),
    day: ImportFixedItemRequest._read_day(json['day']),
    additionalProperties:
        ImportFixedItemRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : ImportFixedItemRequest._readExtras(
            ImportFixedItemRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ImportFixedItemRequestToJson(
  ImportFixedItemRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'amount': ImportFixedItemRequest._write_amount(instance.amount),
  'kind': ?ImportFixedItemRequest._write_kind(instance.kind),
  'part': ?ImportFixedItemRequest._write_part(instance.part),
  'day': ?ImportFixedItemRequest._write_day(instance.day),
};
