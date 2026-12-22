// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefreshResponse _$RefreshResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['access_token', 'token_type', 'expires_in'],
    disallowNullValues: const [
      'access_token',
      'refresh_token',
      'token_type',
      'expires_in',
    ],
  );
  return RefreshResponse(
    accessToken: json['access_token'] as String,
    refreshToken: json['refresh_token'] as String?,
    tokenType: json['token_type'] as String,
    expiresIn: RefreshResponse._read_expiresIn(json['expires_in']),
    additionalProperties:
        RefreshResponse._extras(json, 'additionalProperties') == null
        ? const {}
        : RefreshResponse._readExtras(
            RefreshResponse._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$RefreshResponseToJson(RefreshResponse instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': ?instance.refreshToken,
      'token_type': instance.tokenType,
      'expires_in': ?RefreshResponse._write_expiresIn(instance.expiresIn),
    };
