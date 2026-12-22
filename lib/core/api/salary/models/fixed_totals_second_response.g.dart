// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_totals_second_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FixedTotalsSecond$Response _$FixedTotalsSecond$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, requiredKeys: const ['income', 'expense']);
  return FixedTotalsSecond$Response(
    income: FixedTotalsSecond$Response._read_income(json['income']),
    expense: FixedTotalsSecond$Response._read_expense(json['expense']),
    additionalProperties:
        FixedTotalsSecond$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : FixedTotalsSecond$Response._readExtras(
            FixedTotalsSecond$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$FixedTotalsSecond$ResponseToJson(
  FixedTotalsSecond$Response instance,
) => <String, dynamic>{
  'income': FixedTotalsSecond$Response._write_income(instance.income),
  'expense': FixedTotalsSecond$Response._write_expense(instance.expense),
};
