class AnalysisModel
{
  final String id;
  final String diseaseName;
  final double confidence;
  final String imageUrl;
  final DateTime createdAt;
  AnalysisModel({
    required this.id,
    required this.diseaseName,
    required this.confidence,
    required this.imageUrl,
    required this.createdAt,
  });
  Map<String, dynamic> toJson()
  {
    return
      {
      'diseaseName': diseaseName,
      'confidence': confidence,
      'imageUrl': imageUrl,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }
  factory AnalysisModel.fromJson(String id, Map<String, dynamic> json)
  {
    return AnalysisModel(
      id: id,
      diseaseName: json['diseaseName'] ?? '',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(json['createdAt']),
    );
  }
}