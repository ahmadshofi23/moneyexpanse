import 'package:moneyexpenseapp/domain/entity/transaction_entities.dart';

abstract class TransactionRepository {
  Future<TransactionEntities> addTransaction(TransactionEntities t);
  Future<List<TransactionEntities>> getAllTransactions();
  Future<void> deleteTransaction(int id);
  Future<void> updateTransaction(TransactionEntities t);
  Future<List<TransactionEntities>> getAllTransanctionToDay();
  Future<List<TransactionEntities>> getAllTransationYesterDay();
}
