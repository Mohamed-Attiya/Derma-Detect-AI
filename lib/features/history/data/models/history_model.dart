import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import '../../domain/entities/history_entity.dart';

part 'history_model.g.dart';

@HiveType(typeId: 0)
class HistoryModel extends HistoryEntity {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String diseaseName;
  @HiveField(2)
  final double confidence;
  @HiveField(3)
  final String imagePath;
  @HiveField(4)
  final DateTime createdAt;
  @HiveField(5)
  final String? userId;

  const HistoryModel({
    required this.id,
    required this.diseaseName,
    required this.confidence,
    required this.imagePath,
    required this.createdAt,
    this.userId,
  }) : super(
          id: id,
          diseaseName: diseaseName,
          confidence: confidence,
          imagePath: imagePath,
          createdAt: createdAt,
          userId: userId,
        );

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      id: json['id'] ?? '',
      diseaseName: json['diseaseName'] ?? '',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      imagePath: json['imagePath'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['createdAt']),
      userId: json['userId'],
    );
  }

  factory HistoryModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return HistoryModel(
      id: doc.id,
      diseaseName: data['diseaseName'] ?? '',
      confidence: (data['confidence'] ?? 0.0).toDouble(),
      imagePath: data['imagePath'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(data['createdAt']),
      userId: data['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'diseaseName': diseaseName,
      'confidence': confidence,
      'imagePath': imagePath,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'userId': userId,
    };
  }
}