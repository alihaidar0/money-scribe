// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fixed_totals_first_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FixedTotalsFirst$Response _$FixedTotalsFirst$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, requiredKeys: const ['income', 'expense']);
  return FixedTotalsFirst$Response(
    income: FixedTotalsFirst$Response._read_income(json['income']),
    expense: FixedTotalsFirst$Response._read_expense(json['expense']),
    additionalProperties:
        FixedTotalsFirst$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : FixedTotalsFirst$Response._readExtras(
            FixedTotalsFirst$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$FixedTotalsFirst$ResponseToJson(
  FixedTotalsFirst$Response instance,
) => <String, dynamic>{
  'income': FixedTotalsFirst$Response._write_income(instance.income),
  'expense': FixedTotalsFirst$Response._write_expense(instance.expense),
};
