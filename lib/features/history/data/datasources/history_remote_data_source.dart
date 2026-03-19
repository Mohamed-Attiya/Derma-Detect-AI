import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/constants/app_constants.dart';
import '../models/history_model.dart';
import 'package:skin_disease_detect/core/errors/exceptions.dart';

abstract class HistoryRemoteDataSource {
  Future<List<HistoryModel>> getHistory(String userId);
  Future<void> saveHistory(HistoryModel history);
  Future<void> deleteHistory(String id);
  Future<void> clearHistory(String userId);
}

@LazySingleton(as: HistoryRemoteDataSource)
class HistoryRemoteDataSourceImpl implements HistoryRemoteDataSource {
  final FirebaseFirestore firestore;

  HistoryRemoteDataSourceImpl(this.firestore);

  @override
  Future<List<HistoryModel>> getHistory(String userId) async {
    try {
      final querySnapshot = await firestore
          .collection(AppConstants.analysisCollection)
          .where('userId', isEqualTo: userId)
          .get();
      return querySnapshot.docs.map((doc) => HistoryModel.fromDocument(doc)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> saveHistory(HistoryModel history) async {
    try {
      // Use set instead of add to specify ID if generated locally, or let firestore generate and we update ID?
      // Since we want ID to be consistent, we might want to generate ID locally or use Firestore ID.
      // If we use ID from Entity (which is generated), we use .doc(id).set()
      await firestore
          .collection(AppConstants.analysisCollection)
          .doc(history.id)
          .set(history.toJson());
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteHistory(String id) async {
    try {
      await firestore.collection(AppConstants.analysisCollection).doc(id).delete();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> clearHistory(String userId) async {
    try {
      final snapshot = await firestore
          .collection(AppConstants.analysisCollection)
          .where('userId', isEqualTo: userId)
          .get();
      final batch = firestore.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
