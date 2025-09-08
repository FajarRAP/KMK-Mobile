import 'package:hive_ce/hive.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:kmk/features/auth/domain/entities/access_credentials_entity.dart';

part 'access_credentials_model.g.dart';

@JsonSerializable()
class AccessCredentialsModel extends HiveObject {
  final bool production;
  final bool settingRatio;
  final bool fotp;
  final bool ftt;
  final bool concp;
  final bool sustainability;
  final bool miScore;
  final bool accidents;
  final bool nearmiss;
  final bool compliance;
  final bool costBudget;

  AccessCredentialsModel({
    required this.production,
    required this.settingRatio,
    required this.fotp,
    required this.ftt,
    required this.concp,
    required this.sustainability,
    required this.miScore,
    required this.accidents,
    required this.nearmiss,
    required this.compliance,
    required this.costBudget,
  });

  factory AccessCredentialsModel.fromJson(Map<String, dynamic> json) =>
      _$AccessCredentialsModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccessCredentialsModelToJson(this);

  AccessCredentialsEntity toEntity() {
    return AccessCredentialsEntity(
      production: production,
      settingRatio: settingRatio,
      fotp: fotp,
      ftt: ftt,
      concp: concp,
      sustainability: sustainability,
      miScore: miScore,
      accidents: accidents,
      nearmiss: nearmiss,
      compliance: compliance,
      costBudget: costBudget,
    );
  }
}
