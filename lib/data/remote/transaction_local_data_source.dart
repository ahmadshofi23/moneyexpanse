import 'package:moneyexpenseapp/data/db_helper.dart';
import 'package:moneyexpenseapp/data/models/transaction_model.dart';

abstract class TransactionLocalDataSource {
  Future<TransactionModel> insertTransaction(TransactionModel t);
  Future<List<TransactionModel>> getAllTransactions();
  Future<int> deleteTransaction(int id);
  Future<int> updateTransaction(TransactionModel t);
}

class TransactionLocalDataSourceImpl implements TransactionLocalDataSource {
  final DatabaseHelper dbHelper;

  TransactionLocalDataSourceImpl({required this.dbHelper});

  static const String table = 'transactions';

  @override
  Future<TransactionModel> insertTransaction(TransactionModel t) async {
    final id = await dbHelper.insert(table, t.toMap());
    return t.copyWith(id: id);
  }

  @override
  Future<List<TransactionModel>> getAllTransactions() async {
    final rows = await dbHelper.queryAll(table);
    return rows.map((r) => TransactionModel.fromMap(r)).toList();
  }

  @override
  Future<int> deleteTransaction(int id) async {
    return await dbHelper.delete(table, id);
  }

  @override
  Future<int> updateTransaction(TransactionModel t) async {
    return await dbHelper.update(table, t.toMap());
  }
}
