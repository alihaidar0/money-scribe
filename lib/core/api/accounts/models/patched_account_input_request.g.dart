// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_account_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedAccountInputRequest _$PatchedAccountInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['name', 'kind']);
  return PatchedAccountInputRequest(
    name: json['name'] as String?,
    kind: PatchedAccountInputRequest._read_kind(json['kind']),
    additionalProperties:
        PatchedAccountInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : PatchedAccountInputRequest._readExtras(
            PatchedAccountInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedAccountInputRequestToJson(
  PatchedAccountInputRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'kind': ?PatchedAccountInputRequest._write_kind(instance.kind),
};
