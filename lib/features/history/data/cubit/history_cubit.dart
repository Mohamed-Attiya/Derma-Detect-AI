// ignore_for_file: prefer_conditional_assignment, avoid_print
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:skin_disease_detect/core/constants/app_constants.dart';
import '../models/history_model.dart';
import 'history_state.dart';
class HistoryCubit extends Cubit<HistoryState>
{
  final FirebaseFirestore _firestore;
  Box<AnalysisHistory>? _hiveBox;
  HistoryCubit({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        super(HistoryInitial());
  Future<Box<AnalysisHistory>> _getHiveBox() async
  {
    if (_hiveBox == null)
    {
      _hiveBox = await Hive.openBox<AnalysisHistory>('skin_analysis');
    }
    return _hiveBox!;
  }
  Future<void> saveAnalysisResult({
    required File imageFile,
    required String diseaseName,
    required double confidence,
    required String userId,
  }) async
  {
    emit(HistoryUploading());
    try
    {
      final box = await _getHiveBox();
      final docRef = await _firestore.collection(AppConstants.analysisCollection).add({
        'diseaseName': diseaseName,
        'confidence': confidence,
        'imagePath': imageFile.path,
        'createdAt': DateTime.now().millisecondsSinceEpoch,
        'userId': userId,
      });
      final history = AnalysisHistory(
        id: docRef.id,
        diseaseName: diseaseName,
        confidence: confidence,
        imagePath: imageFile.path,
        createdAt: DateTime.now(),
        userId: userId,
      );
      await box.put(history.id, history);
      emit(HistoryUploadSuccess(history: history));
      await loadHistory(userId);
    } catch (e)
    {
      emit(HistoryUploadError(error: "Failed to save analysis: $e"));
    }
  }
  Future<void> loadHistory(String userId) async
  {
    emit(HistoryLoading());
    try
    {
      final box = await _getHiveBox();
      final localHistories = _loadFromHive(box, userId);
      if (localHistories.isNotEmpty)
      {
        emit(HistoryLoaded(histories: localHistories));
      }
      final querySnapshot = await _firestore
          .collection(AppConstants.analysisCollection)
          .where('userId', isEqualTo: userId)
          .get();
      final histories = querySnapshot.docs
          .map((doc) => AnalysisHistory.fromDocument(doc))
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      await _updateHive(box, histories);
      emit(HistoryLoaded(histories: histories));
    } catch (e)
    {
      final box = await _getHiveBox();
      final localHistories = _loadFromHive(box, userId);
      if (localHistories.isNotEmpty)
      {
        emit(HistoryLoaded(histories: localHistories));
      } else
      {
        emit(HistoryError(error: "Failed to load history: $e"));
      }
    }
  }
  List<AnalysisHistory> _loadFromHive(Box<AnalysisHistory> box, String userId)
  {
    try
    {
      final allHistories = box.values.toList();
      return allHistories
          .where((history) => history.userId == userId)
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e)
    {
      print('Error loading from Hive: $e');
      return [];
    }
  }
  Future<void> _updateHive(Box<AnalysisHistory> box, List<AnalysisHistory> histories) async
  {
    try
    {
      await box.clear();
      for (final history in histories)
      {
        await box.put(history.id, history);
      }
    } catch (e)
    {
      print('Error updating Hive: $e');
    }
  }
  Future<void> deleteAnalysis(String analysisId, String userId) async
  {
    try
    {
      final box = await _getHiveBox();
      await _firestore
          .collection(AppConstants.analysisCollection)
          .doc(analysisId)
          .delete();
      await box.delete(analysisId);
      await loadHistory(userId);
    } catch (e)
    {
      emit(HistoryError(error: "Failed to delete analysis: $e"));
    }
  }
  Future<void> clearAllHistory(String userId) async
  {
    try
    {
      final box = await _getHiveBox();
      final querySnapshot = await _firestore
          .collection(AppConstants.analysisCollection)
          .where('userId', isEqualTo: userId)
          .get();
      final batch = _firestore.batch();
      for (final doc in querySnapshot.docs)
      {
        batch.delete(doc.reference);
      }
      await batch.commit();
      final historiesToDelete = box.values
          .where((history) => history.userId == userId)
          .map((history) => history.id)
          .toList();
      await box.deleteAll(historiesToDelete);
      await loadHistory(userId);
    } catch (e)
    {
      emit(HistoryError(error: "Failed to clear history: $e"));
    }
  }
  Future<void> loadLocalHistory(String userId) async
  {
    try
    {
      final box = await _getHiveBox();
      final localHistories = _loadFromHive(box, userId);
      if (localHistories.isNotEmpty)
      {
        emit(HistoryLoaded(histories: localHistories));
      } else
      {
        emit(HistoryError(error: "No local history found"));
      }
    } catch (e)
    {
      emit(HistoryError(error: "Error loading local history: $e"));
    }
  }
  @override
  Future<void> close()
  {
    _hiveBox?.close();
    return super.close();
  }
}