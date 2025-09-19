import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/repositories/expense_repository.dart';

class CategoryChip extends StatelessWidget {
  final CategoryTotal data;

  const CategoryChip({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final f = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp. ',
      decimalDigits: 0,
    );
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 6, top: 6, bottom: 6, left: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(_iconFor(data.name), height: 36, width: 36,),
          const SizedBox(height: 12),
          Text(data.name, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(
            f.format(data.total),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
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
