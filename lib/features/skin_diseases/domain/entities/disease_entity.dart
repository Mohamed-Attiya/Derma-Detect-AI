import 'package:equatable/equatable.dart';

class DiseaseEntity extends Equatable {
  final String name;
  final double confidence;
  final String description; // Optional
  final String treatment;   // Optional

  const DiseaseEntity({
    required this.name,
    required this.confidence,
    this.description = '',
    this.treatment = '',
  });

  @override
  List<Object?> get props => [name, confidence, description, treatment];
}
