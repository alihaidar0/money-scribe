// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_account_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedAccountList$Response _$PaginatedAccountList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedAccountList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Account$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedAccountList$Response._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedAccountList$Response._readExtras(
            PaginatedAccountList$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedAccountList$ResponseToJson(
  PaginatedAccountList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
