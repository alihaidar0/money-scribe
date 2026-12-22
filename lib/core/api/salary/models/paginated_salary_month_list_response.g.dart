// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_salary_month_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSalaryMonthList$Response _$PaginatedSalaryMonthList$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['next', 'previous', 'results'],
    disallowNullValues: const ['results'],
  );
  return PaginatedSalaryMonthList$Response(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    results: (json['results'] as List<dynamic>)
        .map((e) => SalaryMonth$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        PaginatedSalaryMonthList$Response._extras(
              json,
              'additionalProperties',
            ) ==
            null
        ? const {}
        : PaginatedSalaryMonthList$Response._readExtras(
            PaginatedSalaryMonthList$Response._extras(
              json,
              'additionalProperties',
            ),
          ),
  );
}

Map<String, dynamic> _$PaginatedSalaryMonthList$ResponseToJson(
  PaginatedSalaryMonthList$Response instance,
) => <String, dynamic>{
  'next': instance.next,
  'previous': instance.previous,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
