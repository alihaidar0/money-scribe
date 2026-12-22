// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'month_report_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthReport$Response _$MonthReport$ResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'month',
      'currency',
      'has_data',
      'currencies',
      'income_transactions',
      'purchases',
      'categories',
      'first_part',
      'second_part',
    ],
    disallowNullValues: const [
      'month',
      'has_data',
      'currencies',
      'categories',
      'first_part',
      'second_part',
    ],
  );
  return MonthReport$Response(
    month: json['month'] as String,
    currency: MonthReport$Response._read_currency(json['currency']),
    hasData: json['has_data'] as bool,
    currencies: MonthReport$Response._read_currencies(json['currencies']),
    incomeTransactions: MonthReport$Response._read_incomeTransactions(
      json['income_transactions'],
    ),
    purchases: MonthReport$Response._read_purchases(json['purchases']),
    categories: (json['categories'] as List<dynamic>)
        .map((e) => CategorySpend$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    firstPart: MonthReportFirstPart$Response.fromJson(
      json['first_part'] as Map<String, dynamic>,
    ),
    secondPart: MonthReportSecondPart$Response.fromJson(
      json['second_part'] as Map<String, dynamic>,
    ),
    additionalProperties:
        MonthReport$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : MonthReport$Response._readExtras(
            MonthReport$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MonthReport$ResponseToJson(
  MonthReport$Response instance,
) => <String, dynamic>{
  'month': instance.month,
  'currency': MonthReport$Response._write_currency(instance.currency),
  'has_data': instance.hasData,
  'currencies': ?MonthReport$Response._write_currencies(instance.currencies),
  'income_transactions': MonthReport$Response._write_incomeTransactions(
    instance.incomeTransactions,
  ),
  'purchases': MonthReport$Response._write_purchases(instance.purchases),
  'categories': instance.categories.map((e) => e.toJson()).toList(),
  'first_part': instance.firstPart.toJson(),
  'second_part': instance.secondPart.toJson(),
};
