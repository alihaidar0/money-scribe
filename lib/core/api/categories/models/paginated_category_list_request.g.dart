// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_category_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedCategoryList$Request _$PaginatedCategoryList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedCategoryList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Category$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedCategoryList$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedCategoryList$Request._readExtras(
            PaginatedCategoryList$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedCategoryList$RequestToJson(
  PaginatedCategoryList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
