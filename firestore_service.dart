import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  CollectionReference get usersRef => _db.collection('users');
  CollectionReference get jobsRef => _db.collection('jobs');
  CollectionReference get walletsRef => _db.collection('wallets');
  CollectionReference get escrowsRef => _db.collection('escrows');
  CollectionReference get transactionsRef => _db.collection('transactions');

  Future<String> createEscrow(String jobId, String payerId, double amount) async {
    final doc = await escrowsRef.add({
      'jobId': jobId,
      'payerId': payerId,
      'amount': amount,
      'status': 'held',
      'createdAt': FieldValue.serverTimestamp()
    });
    return doc.id;
  }

  Future<void> releaseEscrow(String escrowId, String labourId, double labourAmount, double commission) async {
    await escrowsRef.doc(escrowId).update({'status': 'released', 'releasedAt': FieldValue.serverTimestamp()});
    final wRef = walletsRef.doc(labourId);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(wRef);
      double balance = 0;
      if (snap.exists) balance = (snap.data() as Map)['balance']?.toDouble() ?? 0.0;
      balance += labourAmount;
      tx.set(wRef, {'balance': balance}, SetOptions(merge: true));
    });
    await transactionsRef.add({ 'escrowId': escrowId, 'labourId': labourId, 'labourAmount': labourAmount, 'commission': commission, 'createdAt': FieldValue.serverTimestamp() });
  }
}
