// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_category_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedCategoryList$Response _$PaginatedCategoryList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedCategoryList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Category$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedCategoryList$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedCategoryList$Response._readExtras(
            PaginatedCategoryList$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PaginatedCategoryList$ResponseToJson(
  PaginatedCategoryList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
