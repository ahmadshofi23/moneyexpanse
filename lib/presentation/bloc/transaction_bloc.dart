// lib/presentation/bloc/transaction_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moneyexpenseapp/data/repository/transaction_repository.dart';
import 'package:moneyexpenseapp/presentation/bloc/transation_state.dart';
import 'transaction_event.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository repository;

  TransactionBloc({required this.repository}) : super(TransactionInitial()) {
    on<LoadTransactions>((event, emit) async {
      emit(TransactionLoading());
      try {
        final listToday = await repository.getAllTransanctionToDay();
        final listALl = await repository.getAllTransactions();

        final listYesterday = await repository.getAllTransationYesterDay();

        // hitung total hari ini
        final now = DateTime.now();
        final startOfDay = DateTime(now.year, now.month, now.day);
        final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

        final todayTransactions = listALl.where(
          (t) =>
              t.date.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
              t.date.isBefore(endOfDay.add(const Duration(seconds: 1))),
        );

        final totalToday = todayTransactions.fold(
          0.0,
          (sum, t) => sum + t.amount,
        );

        // hitung total bulan ini
        final startOfMonth = DateTime(now.year, now.month, 1);
        final endOfMonth = DateTime(
          now.year,
          now.month + 1,
          1,
        ).subtract(const Duration(seconds: 1));

        final monthTransactions = listALl.where(
          (t) =>
              t.date.isAfter(
                startOfMonth.subtract(const Duration(seconds: 1)),
              ) &&
              t.date.isBefore(endOfMonth.add(const Duration(seconds: 1))),
        );

        final totalMonth = monthTransactions.fold(
          0.0,
          (sum, t) => sum + t.amount,
        );

        // Hitung total per kategori
        final Map<String, double> totalByCategory = {};
        for (var t in listALl) {
          totalByCategory[t.category.toString()] =
              (totalByCategory[t.category.toString()] ?? 0) + t.amount;
        }

        emit(
          TransactionLoaded(
            listALl,
            listToday,
            listYesterday,
            totalToday,
            totalMonth,
            totalByCategory,
          ),
        );
      } catch (e) {
        emit(TransactionError(e.toString()));
      }
    });

    on<AddTransaction>((event, emit) async {
      emit(TransactionLoading());
      try {
        await repository.addTransaction(event.transaction);
        final list = await repository.getAllTransactions();
        final listToday = await repository.getAllTransanctionToDay();

        final listYesterday = await repository.getAllTransationYesterDay();
        // hitung total hari ini
        final now = DateTime.now();
        final startOfDay = DateTime(now.year, now.month, now.day);
        final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

        final todayTransactions = list.where(
          (t) =>
              t.date.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
              t.date.isBefore(endOfDay.add(const Duration(seconds: 1))),
        );

        final totalToday = todayTransactions.fold(
          0.0,
          (sum, t) => sum + t.amount,
        );

        // hitung total bulan ini
        final startOfMonth = DateTime(now.year, now.month, 1);
        final endOfMonth = DateTime(
          now.year,
          now.month + 1,
          1,
        ).subtract(const Duration(seconds: 1));

        final monthTransactions = list.where(
          (t) =>
              t.date.isAfter(
                startOfMonth.subtract(const Duration(seconds: 1)),
              ) &&
              t.date.isBefore(endOfMonth.add(const Duration(seconds: 1))),
        );

        final totalMonth = monthTransactions.fold(
          0.0,
          (sum, t) => sum + t.amount,
        );
        final Map<String, double> totalByCategory = {};
        for (var t in list) {
          totalByCategory[t.category.toString()] =
              (totalByCategory[t.category.toString()] ?? 0) + t.amount;
        }
        emit(
          TransactionLoaded(
            list,
            listToday,
            listYesterday,
            totalToday,
            totalMonth,
            totalByCategory,
          ),
        );
      } catch (e) {
        emit(TransactionError(e.toString()));
      }
    });

    on<DeleteTransaction>((event, emit) async {
      emit(TransactionLoading());
      try {
        await repository.deleteTransaction(event.id);
        final list = await repository.getAllTransactions();
        final listToday = await repository.getAllTransanctionToDay();
        final listYesterday = await repository.getAllTransationYesterDay();
        // hitung total hari ini
        final now = DateTime.now();
        final startOfDay = DateTime(now.year, now.month, now.day);
        final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

        final todayTransactions = list.where(
          (t) =>
              t.date.isAfter(startOfDay.subtract(const Duration(seconds: 1))) &&
              t.date.isBefore(endOfDay.add(const Duration(seconds: 1))),
        );

        final totalToday = todayTransactions.fold(
          0.0,
          (sum, t) => sum + t.amount,
        );

        // hitung total bulan ini
        final startOfMonth = DateTime(now.year, now.month, 1);
        final endOfMonth = DateTime(
          now.year,
          now.month + 1,
          1,
        ).subtract(const Duration(seconds: 1));

        final monthTransactions = list.where(
          (t) =>
              t.date.isAfter(
                startOfMonth.subtract(const Duration(seconds: 1)),
              ) &&
              t.date.isBefore(endOfMonth.add(const Duration(seconds: 1))),
        );

        final totalMonth = monthTransactions.fold(
          0.0,
          (sum, t) => sum + t.amount,
        );
        final Map<String, double> totalByCategory = {};
        for (var t in list) {
          totalByCategory[t.category.toString()] =
              (totalByCategory[t.category.toString()] ?? 0) + t.amount;
        }
        emit(
          TransactionLoaded(
            list,
            listToday,
            listYesterday,
            totalToday,
            totalMonth,
            totalByCategory,
          ),
        );
      } catch (e) {
        emit(TransactionError(e.toString()));
      }
    });

    on<LoadTodayTransactions>((event, emit) async {
      emit(TransactionLoading());
      try {
        final list = await repository.getAllTransanctionToDay();
        emit(TransactionLoadedToday(list));
      } catch (e) {
        emit(TransactionError(e.toString()));
      }
    });

    on<LoadYesterdayTransactions>((event, emit) async {
      emit(TransactionLoading());
      try {
        final list = await repository.getAllTransationYesterDay();
        emit(TransactionLoadedYesterday(list));
      } catch (e) {
        emit(TransactionError(e.toString()));
      }
    });
  }
}
