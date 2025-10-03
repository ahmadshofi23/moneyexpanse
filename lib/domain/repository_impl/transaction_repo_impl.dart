import 'package:moneyexpenseapp/data/models/transaction_model.dart';
import 'package:moneyexpenseapp/data/remote/transaction_local_data_source.dart';
import 'package:moneyexpenseapp/data/repository/transaction_repository.dart';
import 'package:moneyexpenseapp/domain/entity/transaction_entities.dart';
import 'package:moneyexpenseapp/presentation/ui/home_screen.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource localDataSource;

  TransactionRepositoryImpl({required this.localDataSource});

  @override
  Future<TransactionEntities> addTransaction(TransactionEntities t) async {
    final model = TransactionModel.fromEntity(t);
    final saved = await localDataSource.insertTransaction(model);
    return saved.toEntity();
  }

  @override
  Future<List<TransactionEntities>> getAllTransactions() async {
    final models = await localDataSource.getAllTransactions();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> deleteTransaction(int id) async {
    await localDataSource.deleteTransaction(id);
  }

  @override
  Future<void> updateTransaction(TransactionEntities t) async {
    final model = TransactionModel.fromEntity(t);
    await localDataSource.updateTransaction(model);
  }

  Future<List<TransactionEntities>> getAllTransanctionToDay() async {
    final models = await localDataSource.getAllTransactions();

    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day, 0, 0, 0);
    final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

    for (var m in models) {
      print("transaksi: ${m.title}, date: ${m.date}");
    }

    final todayTransactions =
        models.where((model) {
          final date = model.date;
          return date.compareTo(startOfDay) >= 0 &&
              date.compareTo(endOfDay) <= 0;
        }).toList();

    return todayTransactions.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<TransactionEntities>> getAllTransationYesterDay() async {
    final models = await localDataSource.getAllTransactions();

    final yesterday = DateTime.now().subtract(const Duration(days: 1));

    final filtered =
        models.where((m) {
          return m.date.year == yesterday.year &&
              m.date.month == yesterday.month &&
              m.date.day == yesterday.day;
        }).toList();

    return filtered.map((m) {
      return TransactionEntities(
        id: m.id,
        title: m.title,
        amount: m.amount,
        date: m.date,
        category: m.category,
        urlIcon: getCategoryIconPath(m.category.name),
      );
    }).toList();
  }
}
