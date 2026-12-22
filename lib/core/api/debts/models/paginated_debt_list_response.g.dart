// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_debt_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedDebtList$Response _$PaginatedDebtList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedDebtList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Debt$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedDebtList$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedDebtList$Response._readExtras(
            PaginatedDebtList$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedDebtList$ResponseToJson(
  PaginatedDebtList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
