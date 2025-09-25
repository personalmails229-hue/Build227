import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../services/payment_service.dart';

class PostJobScreen extends StatefulWidget {
  final String posterId;
  const PostJobScreen({Key? key, required this.posterId}) : super(key: key);
  @override State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final _title = TextEditingController();
  final _budget = TextEditingController();
  final FirestoreService _fs = FirestoreService();
  final PaymentService _ps = PaymentService();

  @override Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: const Text('Post Job')), body: Padding(padding: const EdgeInsets.all(12.0), child: Column(children:[ TextField(controller: _title, decoration: const InputDecoration(labelText: 'Title')), TextField(controller: _budget, decoration: const InputDecoration(labelText: 'Budget')), const SizedBox(height:12), ElevatedButton(onPressed: () async {
      final amt = double.tryParse(_budget.text) ?? 0;
      final postingFee = 30;
      _ps.openCheckout(amountInRupees: postingFee.toInt(), name: 'Posting Fee', email: 'demo@buildmate.com', contact: '9999999999');
      final jobData = {'title': _title.text, 'budget': amt, 'posterId': widget.posterId};
      final id = await _fs.postJob(jobData);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Job posted: \$id (mock)')));
    }, child: const Text('Pay ₹30 and Post')) ])));
  }
}
