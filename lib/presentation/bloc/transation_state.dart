import 'package:equatable/equatable.dart';
import 'package:moneyexpenseapp/domain/entity/transaction_entities.dart';

abstract class TransactionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TransactionInitial extends TransactionState {}

class TransactionLoading extends TransactionState {}

class TransactionLoaded extends TransactionState {
  final List<TransactionEntities> transactions;
  final List<TransactionEntities> transactionsToday;
  final List<TransactionEntities> transactionsYesterday;
  final double? totalToday;
  final double? totalMonth;
  final Map<String, double> totalByCategory;
  TransactionLoaded(
    this.transactions,
    this.transactionsToday,
    this.transactionsYesterday,
    this.totalToday,
    this.totalMonth,
    this.totalByCategory,
  );

  @override
  List<Object?> get props => [transactions];
}

class TransactionError extends TransactionState {
  final String message;
  TransactionError(this.message);

  @override
  List<Object?> get props => [message];
}

class TransactionLoadedToday extends TransactionState {
  final List<TransactionEntities> transactions;
  TransactionLoadedToday(this.transactions);

  @override
  List<Object?> get props => [transactions];
}

class TransactionLoadedYesterday extends TransactionState {
  final List<TransactionEntities> transactions;
  TransactionLoadedYesterday(this.transactions);

  @override
  List<Object?> get props => [transactions];
}
