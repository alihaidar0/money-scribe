// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'part_totals_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PartTotals$Response _$PartTotals$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['income', 'expense']);
  return PartTotals$Response(
    income: PartTotals$Response._read_income(json['income']),
    expense: PartTotals$Response._read_expense(json['expense']),
    additionalProperties:
        PartTotals$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : PartTotals$Response._readExtras(
            PartTotals$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PartTotals$ResponseToJson(
  PartTotals$Response instance,
) => <String, dynamic>{
  'income': PartTotals$Response._write_income(instance.income),
  'expense': PartTotals$Response._write_expense(instance.expense),
};
