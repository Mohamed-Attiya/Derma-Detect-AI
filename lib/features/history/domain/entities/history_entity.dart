import 'package:equatable/equatable.dart';

class HistoryEntity extends Equatable {
  final String id;
  final String diseaseName;
  final double confidence;
  final String imagePath;
  final DateTime createdAt;
  final String? userId;

  const HistoryEntity({
    required this.id,
    required this.diseaseName,
    required this.confidence,
    required this.imagePath,
    required this.createdAt,
    this.userId,
  });

  @override
  List<Object?> get props => [id, diseaseName, confidence, imagePath, createdAt, userId];
}
