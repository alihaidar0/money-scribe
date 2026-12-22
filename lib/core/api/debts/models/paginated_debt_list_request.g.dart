// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_debt_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedDebtList$Request _$PaginatedDebtList$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedDebtList$Request(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Debt$Request.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedDebtList$Request._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedDebtList$Request._readExtras(
            PaginatedDebtList$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedDebtList$RequestToJson(
  PaginatedDebtList$Request instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
