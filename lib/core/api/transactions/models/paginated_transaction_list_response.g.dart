// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_transaction_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedTransactionList$Response _$PaginatedTransactionList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedTransactionList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => Transaction$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedTransactionList$Response._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : PaginatedTransactionList$Response._readExtras(
            PaginatedTransactionList$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PaginatedTransactionList$ResponseToJson(
  PaginatedTransactionList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
