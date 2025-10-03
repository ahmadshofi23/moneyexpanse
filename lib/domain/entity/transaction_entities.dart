import 'category.dart';

class TransactionEntities {
  final int? id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;
  final String? urlIcon;

  TransactionEntities({
    this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.urlIcon,
  });

  TransactionEntities copyWith({
    int? id,
    String? title,
    double? amount,
    DateTime? date,
    Category? category,
    String? urlIcon,
  }) {
    return TransactionEntities(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      urlIcon: urlIcon ?? this.urlIcon,
    );
  }
}
