// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_item_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FixedItemInputRequest _$FixedItemInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['name', 'amount', 'kind'],
    disallowNullValues: const ['name', 'kind', 'part', 'currency'],
  );
  return FixedItemInputRequest(
    name: json['name'] as String,
    amount: FixedItemInputRequest._read_amount(json['amount']),
    kind: FixedItemInputRequest._read_kind(json['kind']),
    part: FixedItemInputRequest._presentValue(json, 'part') == null
        ? PartEnum.first
        : FixedItemInputRequest._read_part(
            FixedItemInputRequest._presentValue(json, 'part') as Object,
          ),
    day: FixedItemInputRequest._read_day(json['day']),
    currency: FixedItemInputRequest._read_currency(json['currency']),
    additionalProperties:
        FixedItemInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : FixedItemInputRequest._readExtras(
            FixedItemInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$FixedItemInputRequestToJson(
  FixedItemInputRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'amount': FixedItemInputRequest._write_amount(instance.amount),
  'kind': ?FixedItemInputRequest._write_kind(instance.kind),
  'part': ?FixedItemInputRequest._write_part(instance.part),
  'day': ?FixedItemInputRequest._write_day(instance.day),
  'currency': ?FixedItemInputRequest._write_currency(instance.currency),
};
