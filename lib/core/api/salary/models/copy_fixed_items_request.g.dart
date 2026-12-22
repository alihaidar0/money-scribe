// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'copy_fixed_items_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CopyFixedItemsRequest _$CopyFixedItemsRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['from']);
  return CopyFixedItemsRequest(
    from: json['from'] as String?,
    additionalProperties:
        CopyFixedItemsRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : CopyFixedItemsRequest._readExtras(
            CopyFixedItemsRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CopyFixedItemsRequestToJson(
  CopyFixedItemsRequest instance,
) => <String, dynamic>{'from': ?instance.from};
