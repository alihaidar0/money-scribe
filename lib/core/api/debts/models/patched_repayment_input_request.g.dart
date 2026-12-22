// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_repayment_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedRepaymentInputRequest _$PatchedRepaymentInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['date']);
  return PatchedRepaymentInputRequest(
    amount: !json.containsKey('amount')
        ? null
        : PatchedRepaymentInputRequest._read_amount(json['amount']),
    date: json['date'] as String?,
    additionalProperties:
        PatchedRepaymentInputRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PatchedRepaymentInputRequest._readExtras(
            PatchedRepaymentInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedRepaymentInputRequestToJson(
  PatchedRepaymentInputRequest instance,
) => <String, dynamic>{
  if (instance.amount case final $value?)
    'amount': PatchedRepaymentInputRequest._write_amount($value),
  'date': ?instance.date,
};
