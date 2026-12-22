// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_token_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetTokenResponse _$ResetTokenResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['reset_token', 'expires_in'],
    disallowNullValues: const ['reset_token', 'expires_in'],
  );
  return ResetTokenResponse(
    resetToken: json['reset_token'] as String,
    expiresIn: ResetTokenResponse._read_expiresIn(json['expires_in']),
    additionalProperties:
        ResetTokenResponse._extras(json, 'additionalProperties') == null
        ? const {}
        : ResetTokenResponse._readExtras(
            ResetTokenResponse._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ResetTokenResponseToJson(ResetTokenResponse instance) =>
    <String, dynamic>{
      'reset_token': instance.resetToken,
      'expires_in': ?ResetTokenResponse._write_expiresIn(instance.expiresIn),
    };
