// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repayment_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RepaymentInputRequest _$RepaymentInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['amount', 'date'],
    disallowNullValues: const ['date'],
  );
  return RepaymentInputRequest(
    amount: RepaymentInputRequest._read_amount(json['amount']),
    date: json['date'] as String,
    additionalProperties:
        RepaymentInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : RepaymentInputRequest._readExtras(
            RepaymentInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$RepaymentInputRequestToJson(
  RepaymentInputRequest instance,
) => <String, dynamic>{
  'amount': RepaymentInputRequest._write_amount(instance.amount),
  'date': instance.date,
};
