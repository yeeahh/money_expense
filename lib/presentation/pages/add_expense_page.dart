import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:money_expense/presentation/widgets/category_picker.dart';
import '../../domain/entities/expense.dart';
import '../bloc/home_bloc.dart';

class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  DateTime? _selectedDate;
  CategoryItem _selectedCategory = kCategories.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Pengeluaran Baru",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Nama Pengeluaran
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: "Nama Pengeluaran",
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                val == null || val.isEmpty ? "Wajib diisi" : null,
              ),
              const SizedBox(height: 16),

              // Kategori
              _categoryField(context),
              const SizedBox(height: 16),

              // Tanggal
              InkWell(
                onTap: () async {
                  final now = DateTime.now();
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: now,
                    firstDate: DateTime(now.year - 1),
                    lastDate: DateTime(now.year + 1),
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedDate = picked;
                    });
                  }
                },
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: "Tanggal Pengeluaran",
                    border: OutlineInputBorder(),
                  ),
                  child: Text(
                    _selectedDate != null
                        ? DateFormat("dd MMM yyyy").format(_selectedDate!)
                        : "Pilih Tanggal",
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Nominal
              TextFormField(
                controller: _amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Nominal",
                  border: OutlineInputBorder(),
                ),
                validator: (val) {
                  if (val == null || val.isEmpty) return "Wajib diisi";
                  if (int.tryParse(val) == null) return "Harus angka";
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Tombol Simpan
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate() &&
                      _selectedDate != null) {
                    context.read<HomeBloc>().add(AddNewExpense(
                      title: _titleCtrl.text,
                      category: _selectedCategory.name,
                      amount: int.parse(_amountCtrl.text),
                      createdAt: _selectedDate!,
                    ));
                    Navigator.pop(context, true);
                  }
                },
                child: const Text("Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryField(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final picked = await showCategoryPicker(
            context, selected: _selectedCategory);
        if (picked != null) {
          setState(() => _selectedCategory = picked);
        }
      },
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: "Kategori",
          border: OutlineInputBorder(),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _selectedCategory.color.withOpacity(.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                  _selectedCategory.icon, color: _selectedCategory.color,
                  size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(_selectedCategory.name)),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}