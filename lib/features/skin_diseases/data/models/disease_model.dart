import '../../domain/entities/disease_entity.dart';

class DiseaseModel extends DiseaseEntity {
  const DiseaseModel({
    required super.name,
    required super.confidence,
    super.description,
    super.treatment,
  });

  factory DiseaseModel.fromJson(Map<String, dynamic> json) {
    return DiseaseModel(
      name: json['class'] ?? json['prediction'] ?? 'Unknown',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      description: json['description'] ?? '',
      treatment: json['treatment'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'class': name,
      'confidence': confidence,
      'description': description,
      'treatment': treatment,
    };
  }
}
