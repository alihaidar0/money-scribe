// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_profile_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedProfileUpdateRequest _$PatchedProfileUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['name']);
  return PatchedProfileUpdateRequest(
    name: json['name'] as String?,
    additionalProperties:
        PatchedProfileUpdateRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PatchedProfileUpdateRequest._readExtras(
            PatchedProfileUpdateRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedProfileUpdateRequestToJson(
  PatchedProfileUpdateRequest instance,
) => <String, dynamic>{'name': ?instance.name};
