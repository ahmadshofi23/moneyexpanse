import 'package:equatable/equatable.dart';
import 'package:moneyexpenseapp/domain/entity/transaction_entities.dart';

abstract class TransactionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTransactions extends TransactionEvent {}

class AddTransaction extends TransactionEvent {
  final TransactionEntities transaction;
  AddTransaction(this.transaction);

  @override
  List<Object?> get props => [transaction];
}

class DeleteTransaction extends TransactionEvent {
  final int id;
  DeleteTransaction(this.id);

  @override
  List<Object?> get props => [id];
}

class LoadTodayTransactions extends TransactionEvent {}

class LoadYesterdayTransactions extends TransactionEvent {}
