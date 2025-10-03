import 'package:moneyexpenseapp/domain/entity/category.dart';
import 'package:moneyexpenseapp/domain/entity/transaction_entities.dart';

class TransactionModel {
  final int? id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  TransactionModel({
    this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });

  // convert model -> map (untuk sqflite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category.name,
    };
  }

  // read from DB map -> model
  factory TransactionModel.fromMap(Map<String, dynamic> m) {
    return TransactionModel(
      id: m['id'] as int?,
      title: m['title'] as String,
      amount: (m['amount'] as num).toDouble(),
      date: DateTime.parse(m['date'] as String),
      category: Category.values.firstWhere(
        (c) => c.name == (m['category'] as String),
      ),
    );
  }

  // create from Entity
  factory TransactionModel.fromEntity(TransactionEntities e) {
    return TransactionModel(
      id: e.id,
      title: e.title,
      amount: e.amount,
      date: e.date,
      category: e.category,
    );
  }

  // convert model -> entity (tambahkan urlIcon dari mapping)
  TransactionEntities toEntity() {
    return TransactionEntities(
      id: id,
      title: title,
      amount: amount,
      date: date,
      category: category,
      urlIcon: _mapCategoryToIcon(category),
    );
  }

  // copyWith untuk menerima id setelah insert
  TransactionModel copyWith({int? id}) {
    return TransactionModel(
      id: id ?? this.id,
      title: title,
      amount: amount,
      date: date,
      category: category,
    );
  }

  // mapping kategori ke asset icon (sesuaikan path asset)
  static String _mapCategoryToIcon(Category category) {
    switch (category) {
      case Category.makanan:
        return 'assets/icons/ic_makanan.svg';
      case Category.internet:
        return 'assets/icons/ic_internet.svg';
      case Category.edukasi:
        return 'assets/icons/ic_edukasi.svg';
      case Category.hadiah:
        return 'assets/icons/ic_hadiah.svg';
      case Category.transport:
        return 'assets/icons/ic_transport.svg';
      case Category.belanja:
        return 'assets/icons/ic_belanja.svg';
      case Category.alat:
        return 'assets/icons/ic_alat.svg';
      case Category.olahraga:
        return 'assets/icons/ic_olahraga.svg';
      case Category.hiburan:
        return 'assets/icons/ic_hiburan.svg';
    }
  }
}
