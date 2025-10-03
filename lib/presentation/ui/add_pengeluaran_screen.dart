import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moneyexpenseapp/domain/entity/category.dart';
import 'package:moneyexpenseapp/domain/entity/transaction_entities.dart';
import 'package:moneyexpenseapp/presentation/bloc/transaction_bloc.dart';
import 'package:moneyexpenseapp/presentation/bloc/transaction_event.dart';

class AddPengeluaranScreen extends StatefulWidget {
  const AddPengeluaranScreen({super.key});

  @override
  State<AddPengeluaranScreen> createState() => _AddPengeluaranScreenState();
}

class _AddPengeluaranScreenState extends State<AddPengeluaranScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Category _category = Category.makanan;
  DateTime _date = DateTime.now();

  String? selectedCategory;
  String? selectedIcon;

  bool _isFormValid = false; // 👉 kontrol tombol

  final List<Map<String, String>> _categories = [
    {
      "name": "Makanan",
      "enum": "makanan",
      "icon": "assets/icons/ic_makanan.svg",
      "color": "0xFFF2C94C",
    },
    {
      "name": "Internet",
      "enum": "internet",
      "icon": "assets/icons/ic_internet.svg",
      "color": "0xFF56CCF2",
    },
    {
      "name": "Edukasi",
      "enum": "edukasi",
      "icon": "assets/icons/ic_edukasi.svg",
      "color": "0xFFF2994A",
    },
    {
      "name": "Hadiah",
      "enum": "hadiah",
      "icon": "assets/icons/ic_hadiah.svg",
      "color": "0xFFEB5757",
    },
    {
      "name": "Transport",
      "enum": "transport",
      "icon": "assets/icons/ic_transport.svg",
      "color": "0xFF9B51E0",
    },
    {
      "name": "Belanja",
      "enum": "belanja",
      "icon": "assets/icons/ic_belanja.svg",
      "color": "0xFF27AE60",
    },
    {
      "name": "Alat",
      "enum": "alat",
      "icon": "assets/icons/ic_alat_rumah.svg",
      "color": "0xFFBB6BD9",
    },
    {
      "name": "Olahraga",
      "enum": "olahraga",
      "icon": "assets/icons/ic_olahraga.svg",
      "color": "0xFF2D9CDB",
    },
    {
      "name": "Hiburan",
      "enum": "hiburan",
      "icon": "assets/icons/ic_hiburan.svg",
      "color": "0xFF2F80ED",
    },
  ];

  @override
  void initState() {
    super.initState();
    // listener untuk validasi otomatis
    _titleController.addListener(_validateForm);
    _amountController.addListener(_validateForm);
    _dateController.addListener(_validateForm);
    _categoryController.addListener(_validateForm);
  }

  void _validateForm() {
    final isValid =
        _titleController.text.isNotEmpty &&
        _amountController.text.isNotEmpty &&
        _dateController.text.isNotEmpty &&
        _categoryController.text.isNotEmpty;

    if (isValid != _isFormValid) {
      setState(() {
        _isFormValid = isValid;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _dateController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Pengeluaran Baru')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Nama
              TextFormField(
                validator:
                    (v) => (v == null || v.isEmpty) ? 'Harus diisi' : null,
                controller: _titleController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                  ),
                  label: const Text('Nama Pengeluaran'),
                  labelStyle: const TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 16),

              // Kategori
              TextFormField(
                controller: _categoryController,
                readOnly: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                  ),
                  label: const Text('Kategori Pengeluaran'),
                  labelStyle: const TextStyle(color: Colors.grey),
                  prefixIcon:
                      selectedIcon != null
                          ? Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(
                              selectedIcon!,
                              width: 24,
                              height: 24,
                            ),
                          )
                          : null,
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 40,
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.grey,
                      size: 18,
                    ),
                    onPressed: _openCategorySheet,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Tanggal
              TextFormField(
                validator:
                    (v) => (v == null || v.isEmpty) ? 'Harus diisi' : null,
                controller: _dateController,
                readOnly: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  label: const Text('Tanggal Pengeluaran'),
                  labelStyle: const TextStyle(color: Colors.grey),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.calendar_today, color: Colors.grey),
                    onPressed: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );

                      if (pickedDate != null) {
                        setState(() {
                          _date = pickedDate;
                          _dateController.text =
                              "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                        });
                        _validateForm();
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Nominal
              TextFormField(
                validator:
                    (v) => (v == null || v.isEmpty) ? 'Harus diisi' : null,
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  label: const Text('Nominal Pengeluaran'),
                  labelStyle: const TextStyle(color: Colors.grey),
                ),
              ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isFormValid ? _save : null, // 👉 disable/enable
                  child: const Text('Simpan'),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color(0xff0A97B0),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openCategorySheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.5,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Pilih Kategori",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // grid kategori
                  Expanded(
                    child: GridView.count(
                      controller: scrollController,
                      crossAxisCount: 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      children:
                          _categories.map((category) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedCategory = category["name"];
                                  selectedIcon = category["icon"];
                                  _categoryController.text = category["name"]!;

                                  _category = Category.values.firstWhere(
                                    (c) => c.name == category["enum"],
                                    orElse: () => Category.makanan,
                                  );
                                });
                                _validateForm();
                                Navigator.pop(context);
                              },
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(
                                        int.parse(category["color"]!),
                                      ),
                                    ),
                                    child: SvgPicture.asset(
                                      category["icon"]!,
                                      width: 28,
                                      height: 28,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    category["name"]!,
                                    style: const TextStyle(fontSize: 13),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final title = _titleController.text;
    final amount =
        double.tryParse(_amountController.text.replaceAll(',', '')) ?? 0.0;

    final t = TransactionEntities(
      title: title,
      amount: amount,
      date: _date,
      category: _category,
      urlIcon: selectedIcon,
    );

    context.read<TransactionBloc>().add(AddTransaction(t));
    Navigator.of(context).pop(true);
  }
}
