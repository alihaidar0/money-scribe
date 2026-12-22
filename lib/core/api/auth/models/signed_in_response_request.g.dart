// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signed_in_response_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignedInResponse$Request _$SignedInResponse$RequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['access_token', 'token_type', 'expires_in', 'user'],
    disallowNullValues: const [
      'access_token',
      'refresh_token',
      'token_type',
      'expires_in',
      'user',
    ],
  );
  return SignedInResponse$Request(
    accessToken: json['access_token'] as String,
    refreshToken: json['refresh_token'] as String?,
    tokenType: json['token_type'] as String,
    expiresIn: SignedInResponse$Request._read_expiresIn(json['expires_in']),
    user: UserSummary$Request.fromJson(json['user'] as Map<String, dynamic>),
    additionalProperties:
        SignedInResponse$Request._extras(json, 'additionalProperties') == null
        ? const {}
        : SignedInResponse$Request._readExtras(
            SignedInResponse$Request._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SignedInResponse$RequestToJson(
  SignedInResponse$Request instance,
) => <String, dynamic>{
  'access_token': instance.accessToken,
  'refresh_token': ?instance.refreshToken,
  'token_type': instance.tokenType,
  'expires_in': ?SignedInResponse$Request._write_expiresIn(instance.expiresIn),
  'user': instance.user.toJson(),
};
