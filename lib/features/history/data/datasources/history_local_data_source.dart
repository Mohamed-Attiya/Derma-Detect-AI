import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import '../models/history_model.dart';

abstract class HistoryLocalDataSource {
  Future<List<HistoryModel>> getHistory(String userId);
  Future<void> saveHistory(HistoryModel history);
  Future<void> deleteHistory(String id);
  Future<void> clearHistory(String userId);
  Future<void> cacheHistory(List<HistoryModel> histories);
}

@LazySingleton(as: HistoryLocalDataSource)
class HistoryLocalDataSourceImpl implements HistoryLocalDataSource {
  Box<HistoryModel>? _box;

  Future<Box<HistoryModel>> _getBox() async {
    if (_box == null || !_box!.isOpen) {
      _box = await Hive.openBox<HistoryModel>('skin_analysis_history');
    }
    return _box!;
  }

  @override
  Future<List<HistoryModel>> getHistory(String userId) async {
    final box = await _getBox();
    return box.values.where((h) => h.userId == userId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> saveHistory(HistoryModel history) async {
    final box = await _getBox();
    await box.put(history.id, history);
  }

  @override
  Future<void> deleteHistory(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  @override
  Future<void> clearHistory(String userId) async {
    final box = await _getBox();
    final keys = box.values.where((h) => h.userId == userId).map((h) => h.id).toList();
    await box.deleteAll(keys);
  }

  @override
  Future<void> cacheHistory(List<HistoryModel> histories) async {
    final box = await _getBox();
    await box.clear(); // Or selective update? Clearing ensures sync with remote.
    // Ideally we merge, but simplicity usually means clear & refill if remote is source of truth.
    // But local might have offline data.
    // For now, let's just put all.
    for (var history in histories) {
      await box.put(history.id, history);
    }
  }
}
