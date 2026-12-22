// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountImportRequest _$AccountImportRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['rows'],
    disallowNullValues: const ['dry_run', 'rows'],
  );
  return AccountImportRequest(
    dryRun: AccountImportRequest._presentValue(json, 'dry_run') == null
        ? false
        : AccountImportRequest._read_dryRun(
            AccountImportRequest._presentValue(json, 'dry_run') as Object,
          ),
    rows: (json['rows'] as List<dynamic>)
        .map((e) => AccountImportRowRequest.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        AccountImportRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : AccountImportRequest._readExtras(
            AccountImportRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$AccountImportRequestToJson(
  AccountImportRequest instance,
) => <String, dynamic>{
  'dry_run': ?AccountImportRequest._write_dryRun(instance.dryRun),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
};

CategoryImportRequest _$CategoryImportRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['rows'],
    disallowNullValues: const ['dry_run', 'rows'],
  );
  return CategoryImportRequest(
    dryRun: CategoryImportRequest._presentValue(json, 'dry_run') == null
        ? false
        : CategoryImportRequest._read_dryRun(
            CategoryImportRequest._presentValue(json, 'dry_run') as Object,
          ),
    rows: (json['rows'] as List<dynamic>)
        .map(
          (e) => CategoryImportRowRequest.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
    additionalProperties:
        CategoryImportRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : CategoryImportRequest._readExtras(
            CategoryImportRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CategoryImportRequestToJson(
  CategoryImportRequest instance,
) => <String, dynamic>{
  'dry_run': ?CategoryImportRequest._write_dryRun(instance.dryRun),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
};

DebtImportRequest _$DebtImportRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['rows'],
    disallowNullValues: const ['dry_run', 'rows'],
  );
  return DebtImportRequest(
    dryRun: DebtImportRequest._presentValue(json, 'dry_run') == null
        ? false
        : DebtImportRequest._read_dryRun(
            DebtImportRequest._presentValue(json, 'dry_run') as Object,
          ),
    rows: (json['rows'] as List<dynamic>)
        .map((e) => DebtImportRowRequest.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        DebtImportRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : DebtImportRequest._readExtras(
            DebtImportRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DebtImportRequestToJson(DebtImportRequest instance) =>
    <String, dynamic>{
      'dry_run': ?DebtImportRequest._write_dryRun(instance.dryRun),
      'rows': instance.rows.map((e) => e.toJson()).toList(),
    };

TransactionImportRequest _$TransactionImportRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['rows'],
    disallowNullValues: const ['dry_run', 'rows'],
  );
  return TransactionImportRequest(
    dryRun: TransactionImportRequest._presentValue(json, 'dry_run') == null
        ? false
        : TransactionImportRequest._read_dryRun(
            TransactionImportRequest._presentValue(json, 'dry_run') as Object,
          ),
    rows: (json['rows'] as List<dynamic>)
        .map(
          (e) =>
              TransactionImportRowRequest.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
    additionalProperties:
        TransactionImportRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : TransactionImportRequest._readExtras(
            TransactionImportRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$TransactionImportRequestToJson(
  TransactionImportRequest instance,
) => <String, dynamic>{
  'dry_run': ?TransactionImportRequest._write_dryRun(instance.dryRun),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
};

SalaryMonthImportRequest _$SalaryMonthImportRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['rows'],
    disallowNullValues: const ['dry_run', 'rows'],
  );
  return SalaryMonthImportRequest(
    dryRun: SalaryMonthImportRequest._presentValue(json, 'dry_run') == null
        ? false
        : SalaryMonthImportRequest._read_dryRun(
            SalaryMonthImportRequest._presentValue(json, 'dry_run') as Object,
          ),
    rows: (json['rows'] as List<dynamic>)
        .map(
          (e) =>
              SalaryMonthImportRowRequest.fromJson(e as Map<String, dynamic>),
        )
        .toList(),
    additionalProperties:
        SalaryMonthImportRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : SalaryMonthImportRequest._readExtras(
            SalaryMonthImportRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SalaryMonthImportRequestToJson(
  SalaryMonthImportRequest instance,
) => <String, dynamic>{
  'dry_run': ?SalaryMonthImportRequest._write_dryRun(instance.dryRun),
  'rows': instance.rows.map((e) => e.toJson()).toList(),
};
