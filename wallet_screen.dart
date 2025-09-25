import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../services/wallet_service.dart';
import '../services/payment_service.dart';

class WalletScreen extends StatefulWidget {
  final String userId;
  const WalletScreen({Key? key, required this.userId}) : super(key: key);

  @override State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final WalletService _ws = WalletService();
  final PaymentService _ps = PaymentService();
  double _balance = 0;
  final _topupCtl = TextEditingController();

  @override void initState(){ super.initState(); _load(); }
  void _load() async { final b = await _ws.getBalance(widget.userId); setState(()=>_balance=b); }

  @override Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text('wallet'.tr())), body: Padding(padding: const EdgeInsets.all(12.0), child: Column(children:[ Text('Balance: ₹\$_balance'), const SizedBox(height:12), TextField(controller: _topupCtl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'topup'.tr())), const SizedBox(height:8), ElevatedButton(onPressed: () { final amt = int.tryParse(_topupCtl.text) ?? 0; if (amt>0) _ps.openCheckout(amountInRupees: amt, name: 'Top-up', email: 'demo@buildmate.com', contact: '9999999999'); }, child: Text('topup'.tr())), const SizedBox(height:12), ElevatedButton(onPressed: () async { try { await _ws.debit(widget.userId, 100); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Debited ₹100 (demo)'))); _load(); } catch(e){ ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: \$e'))); } }, child: Text('withdraw'.tr())), ])));
  }
}
