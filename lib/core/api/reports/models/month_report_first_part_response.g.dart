// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'month_report_first_part_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthReportFirstPart$Response _$MonthReportFirstPart$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['income_transactions', 'purchases', 'categories'],
    disallowNullValues: const ['categories'],
  );
  return MonthReportFirstPart$Response(
    incomeTransactions: MonthReportFirstPart$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: MonthReportFirstPart$Response._read_purchases(json['purchases']),
    categories: (json['categories'] as List<dynamic>)
        .map((e) => CategorySpend$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        MonthReportFirstPart$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : MonthReportFirstPart$Response._readExtras(
            MonthReportFirstPart$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MonthReportFirstPart$ResponseToJson(
  MonthReportFirstPart$Response instance,
) => <String, dynamic>{
  'income_transactions':
      MonthReportFirstPart$Response._write_incomeTransactions(
        instance.incomeTransactions,
      ),
  'purchases': MonthReportFirstPart$Response._write_purchases(
    instance.purchases,
  ),
  'categories': instance.categories.map((e) => e.toJson()).toList(),
};
