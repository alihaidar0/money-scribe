// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_slice_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportSlice$Response _$ReportSlice$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['income_transactions', 'purchases', 'categories'],
    disallowNullValues: const ['categories'],
  );
  return ReportSlice$Response(
    incomeTransactions: ReportSlice$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: ReportSlice$Response._read_purchases(json['purchases']),
    categories: (json['categories'] as List<dynamic>)
        .map((e) => CategorySpend$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        ReportSlice$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : ReportSlice$Response._readExtras(
            ReportSlice$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ReportSlice$ResponseToJson(
  ReportSlice$Response instance,
) => <String, dynamic>{
  'income_transactions': ReportSlice$Response._write_incomeTransactions(
    instance.incomeTransactions,
  ),
  'purchases': ReportSlice$Response._write_purchases(instance.purchases),
  'categories': instance.categories.map((e) => e.toJson()).toList(),
};
