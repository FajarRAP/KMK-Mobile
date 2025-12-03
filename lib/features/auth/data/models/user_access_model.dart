import '../../domain/entities/user_access_entity.dart';

class UserAccessModel extends UserAccessEntity {
  const UserAccessModel({
    required super.production,
    required super.settingRatio,
    required super.fotp,
    required super.ftt,
    required super.concp,
    required super.sustainability,
    required super.miScore,
    required super.accidents,
    required super.nearmiss,
    required super.compliance,
    required super.costBudget,
  });

  factory UserAccessModel.fromJson(Map<String, dynamic> json) {
    return UserAccessModel(
      production: json['production'],
      settingRatio: json['settingRatio'],
      fotp: json['fotp'],
      ftt: json['ftt'],
      concp: json['concp'],
      sustainability: json['sustainability'],
      miScore: json['miScore'],
      accidents: json['accidents'],
      nearmiss: json['nearmiss'],
      compliance: json['compliance'],
      costBudget: json['costBudget'],
    );
  }

  factory UserAccessModel.fromEntity(UserAccessEntity entity) {
    return UserAccessModel(
      production: entity.production,
      settingRatio: entity.settingRatio,
      fotp: entity.fotp,
      ftt: entity.ftt,
      concp: entity.concp,
      sustainability: entity.sustainability,
      miScore: entity.miScore,
      accidents: entity.accidents,
      nearmiss: entity.nearmiss,
      compliance: entity.compliance,
      costBudget: entity.costBudget,
    );
  }

  Map<String, dynamic> toJson() => {
        'production': production,
        'settingRatio': settingRatio,
        'fotp': fotp,
        'ftt': ftt,
        'concp': concp,
        'sustainability': sustainability,
        'miScore': miScore,
        'accidents': accidents,
        'nearmiss': nearmiss,
        'compliance': compliance,
        'costBudget': costBudget,
      };

  UserAccessEntity toEntity() => UserAccessEntity(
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
