// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_repayment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImportRepaymentRequest _$ImportRepaymentRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['date', 'amount'],
    disallowNullValues: const ['date'],
  );
  return ImportRepaymentRequest(
    date: json['date'] as String,
    amount: ImportRepaymentRequest._read_amount(json['amount']),
    additionalProperties:
        ImportRepaymentRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : ImportRepaymentRequest._readExtras(
            ImportRepaymentRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ImportRepaymentRequestToJson(
  ImportRepaymentRequest instance,
) => <String, dynamic>{
  'date': instance.date,
  'amount': ImportRepaymentRequest._write_amount(instance.amount),
};
