import 'package:cloud_firestore/cloud_firestore.dart';

class WalletService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  CollectionReference get walletsRef => _db.collection('wallets');

  Future<double> getBalance(String userId) async {
    final doc = await walletsRef.doc(userId).get();
    if (!doc.exists) return 0.0;
    return (doc.data() as Map)['balance']?.toDouble() ?? 0.0;
  }

  Future<void> credit(String userId, double amount) async {
    final ref = walletsRef.doc(userId);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(ref);
      double b = 0;
      if (snap.exists) b = (snap.data() as Map)['balance']?.toDouble() ?? 0.0;
      b += amount;
      tx.set(ref, {'balance': b}, SetOptions(merge: true));
    });
  }

  Future<void> debit(String userId, double amount) async {
    final ref = walletsRef.doc(userId);
    await _db.runTransaction((tx) async {
      final snap = await tx.get(ref);
      double b = 0;
      if (snap.exists) b = (snap.data() as Map)['balance']?.toDouble() ?? 0.0;
      if (b < amount) throw Exception('Insufficient balance');
      b -= amount;
      tx.set(ref, {'balance': b}, SetOptions(merge: true));
    });
  }
}
