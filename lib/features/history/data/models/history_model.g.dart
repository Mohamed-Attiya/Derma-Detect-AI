// GENERATED CODE - DO NOT MODIFY BY HAND
part of 'history_model.dart';
// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************
class AnalysisHistoryAdapter extends TypeAdapter<AnalysisHistory>
{
  @override
  final int typeId = 1;
  @override
  AnalysisHistory read(BinaryReader reader)
  {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>
    {
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AnalysisHistory(
      id: fields[0] as String,
      diseaseName: fields[1] as String,
      confidence: fields[2] as double,
      imagePath: fields[3] as String,
      createdAt: fields[4] as DateTime,
      userId: fields[5] as String?,
    );
  }
  @override
  void write(BinaryWriter writer, AnalysisHistory obj)
  {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.diseaseName)
      ..writeByte(2)
      ..write(obj.confidence)
      ..writeByte(3)
      ..write(obj.imagePath)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.userId);
  }
  @override
  int get hashCode => typeId.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnalysisHistoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}