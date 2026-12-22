// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_fixed_item_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedFixedItemInputRequest _$PatchedFixedItemInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    disallowNullValues: const ['name', 'kind', 'part', 'currency'],
  );
  return PatchedFixedItemInputRequest(
    name: json['name'] as String?,
    amount: !json.containsKey('amount')
        ? null
        : PatchedFixedItemInputRequest._read_amount(json['amount']),
    kind: PatchedFixedItemInputRequest._read_kind(json['kind']),
    part: PatchedFixedItemInputRequest._presentValue(json, 'part') == null
        ? PartEnum.first
        : PatchedFixedItemInputRequest._read_part(
            PatchedFixedItemInputRequest._presentValue(json, 'part') as Object,
          ),
    day: PatchedFixedItemInputRequest._read_day(json['day']),
    currency: PatchedFixedItemInputRequest._read_currency(json['currency']),
    additionalProperties:
        PatchedFixedItemInputRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PatchedFixedItemInputRequest._readExtras(
            PatchedFixedItemInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedFixedItemInputRequestToJson(
  PatchedFixedItemInputRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  if (instance.amount case final $value?)
    'amount': PatchedFixedItemInputRequest._write_amount($value),
  'kind': ?PatchedFixedItemInputRequest._write_kind(instance.kind),
  'part': ?PatchedFixedItemInputRequest._write_part(instance.part),
  'day': ?PatchedFixedItemInputRequest._write_day(instance.day),
  'currency': ?PatchedFixedItemInputRequest._write_currency(instance.currency),
};
