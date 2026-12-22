// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_result_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImportResult$Response _$ImportResult$ResponseFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'dataset',
      'dry_run',
      'imported',
      'skipped',
      'problems',
    ],
    disallowNullValues: const ['dry_run', 'imported', 'skipped', 'problems'],
  );
  return ImportResult$Response(
    dataset: ImportResult$Response._read_dataset(json['dataset']),
    dryRun: json['dry_run'] as bool,
    imported: ImportResult$Response._read_imported(json['imported']),
    skipped: ImportResult$Response._read_skipped(json['skipped']),
    problems: (json['problems'] as List<dynamic>)
        .map((e) => ImportProblem$Response.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        ImportResult$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : ImportResult$Response._readExtras(
            ImportResult$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ImportResult$ResponseToJson(
  ImportResult$Response instance,
) => <String, dynamic>{
  'dataset': ImportResult$Response._write_dataset(instance.dataset),
  'dry_run': instance.dryRun,
  'imported': ?ImportResult$Response._write_imported(instance.imported),
  'skipped': ?ImportResult$Response._write_skipped(instance.skipped),
  'problems': instance.problems.map((e) => e.toJson()).toList(),
};
