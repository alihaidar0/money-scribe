// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_account_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedAccountList$Request _$PaginatedAccountList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedAccountList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Account$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedAccountList$Request._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedAccountList$Request._readExtras(
            PaginatedAccountList$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedAccountList$RequestToJson(
  PaginatedAccountList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
