// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'month_report_second_part_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthReportSecondPart$Response _$MonthReportSecondPart$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['income_transactions', 'purchases', 'categories'],
    disallowNullValues: const ['categories'],
  );
  return MonthReportSecondPart$Response(
    incomeTransactions: MonthReportSecondPart$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: MonthReportSecondPart$Response._read_purchases(
      json['purchases'],
    ),
    categories: (json['categories'] as List<dynamic>)
        .map((e) => CategorySpend$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        MonthReportSecondPart$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : MonthReportSecondPart$Response._readExtras(
            MonthReportSecondPart$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$MonthReportSecondPart$ResponseToJson(
  MonthReportSecondPart$Response instance,
) => <String, dynamic>{
  'income_transactions':
      MonthReportSecondPart$Response._write_incomeTransactions(
        instance.incomeTransactions,
      ),
  'purchases': MonthReportSecondPart$Response._write_purchases(
    instance.purchases,
  ),
  'categories': instance.categories.map((e) => e.toJson()).toList(),
};
