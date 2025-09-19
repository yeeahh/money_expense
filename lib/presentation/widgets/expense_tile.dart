import 'package:flutter/material.dart';
import '../../domain/entities/expense.dart';
import 'package:intl/intl.dart';

class ExpenseTile extends StatelessWidget {
  final Expense e;
  const ExpenseTile({super.key, required this.e});

  @override
  Widget build(BuildContext context) {
    final f = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp. ', decimalDigits: 0);
    return Card(
      margin:EdgeInsets.symmetric(vertical: 8),
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Image.asset(_iconFor(e.category), height: 36, width: 36,),
        title: Text(e.title),
        trailing: Text(f.format(e.amount), style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(DateFormat.Hm().format(e.createdAt)),
      ),
    );
  }

  String _iconFor(String cat) {
    switch (cat.toLowerCase()) {
      case 'makanan':
        return "assets/makanan.png";
      case 'internet':
        return "assets/internet.png";
      case 'transport':
        return "assets/transport.png";
      case 'alat rumah':
        return "assets/alat_rumah.png";
      case 'belanja':
        return "assets/belanja.png";
      case 'hadiah':
        return "assets/hadiah.png";
      case 'olahraga':
        return "assets/olahraga.png";
      case 'edukasi':
        return "assets/edukasi.png";
      default:
        return "assets/hiburan.png";
    }
  }
}