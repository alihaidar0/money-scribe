// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_out_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignOutRequest _$SignOutRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(json, disallowNullValues: const ['refresh_token']);
  return SignOutRequest(
    refreshToken: json['refresh_token'] as String?,
    additionalProperties:
        SignOutRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : SignOutRequest._readExtras(
            SignOutRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SignOutRequestToJson(SignOutRequest instance) =>
    <String, dynamic>{'refresh_token': ?instance.refreshToken};
