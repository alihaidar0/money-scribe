// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_spend_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategorySpend$Response _$CategorySpend$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'category_id',
      'category_key',
      'name',
      'icon',
      'amount',
    ],
    disallowNullValues: const ['category_id', 'name', 'icon'],
  );
  return CategorySpend$Response(
    categoryId: json['category_id'] as String,
    categoryKey: json['category_key'] as String?,
    name: json['name'] as String,
    icon: json['icon'] as String,
    amount: CategorySpend$Response._read_amount(json['amount']),
    additionalProperties:
        CategorySpend$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : CategorySpend$Response._readExtras(
            CategorySpend$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CategorySpend$ResponseToJson(
  CategorySpend$Response instance,
) => <String, dynamic>{
  'category_id': instance.categoryId,
  'category_key': instance.categoryKey,
  'name': instance.name,
  'icon': instance.icon,
  'amount': CategorySpend$Response._write_amount(instance.amount),
};
