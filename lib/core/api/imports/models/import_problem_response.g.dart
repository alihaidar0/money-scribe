// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_problem_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImportProblem$Response _$ImportProblem$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['row', 'code', 'attr'],
    disallowNullValues: const ['row', 'code'],
  );
  return ImportProblem$Response(
    row: ImportProblem$Response._read_row(json['row']),
    code: json['code'] as String,
    attr: json['attr'] as String?,
    additionalProperties:
        ImportProblem$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : ImportProblem$Response._readExtras(
            ImportProblem$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ImportProblem$ResponseToJson(
  ImportProblem$Response instance,
) => <String, dynamic>{
  'row': ?ImportProblem$Response._write_row(instance.row),
  'code': instance.code,
  'attr': instance.attr,
};
