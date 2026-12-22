// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signed_in_response_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignedInResponse$Response _$SignedInResponse$ResponseFromJson(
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
  return SignedInResponse$Response(
    accessToken: json['access_token'] as String,
    refreshToken: json['refresh_token'] as String?,
    tokenType: json['token_type'] as String,
    expiresIn: SignedInResponse$Response._read_expiresIn(json['expires_in']),
    user: UserSummary$Response.fromJson(json['user'] as Map<String, dynamic>),
    additionalProperties:
        SignedInResponse$Response._extras(json, 'additionalProperties') == null
        ? const {}
        : SignedInResponse$Response._readExtras(
            SignedInResponse$Response._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SignedInResponse$ResponseToJson(
  SignedInResponse$Response instance,
) => <String, dynamic>{
  'access_token': instance.accessToken,
  'refresh_token': ?instance.refreshToken,
  'token_type': instance.tokenType,
  'expires_in': ?SignedInResponse$Response._write_expiresIn(instance.expiresIn),
  'user': instance.user.toJson(),
};
