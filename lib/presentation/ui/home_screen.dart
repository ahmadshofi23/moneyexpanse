import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:moneyexpenseapp/presentation/bloc/transaction_bloc.dart';
import 'package:moneyexpenseapp/presentation/bloc/transaction_event.dart';
import 'package:moneyexpenseapp/presentation/bloc/transation_state.dart';
import 'package:moneyexpenseapp/presentation/ui/add_pengeluaran_screen.dart';
import 'package:moneyexpenseapp/utils/currency_formatter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              const Text(
                'Hallo, User!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const Text(
                'Jangan lupa catat keuanganmu setiap hari!',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 18),

              // Ringkasan
              _buildSummary(),
              const SizedBox(height: 18),

              // Kategori
              _buildKategori(),
              const SizedBox(height: 18),

              // Bagian Hari Ini dengan BlocBuilder
              const Text(
                'Hari ini',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff333333),
                ),
              ),
              const SizedBox(height: 8),
              BlocBuilder<TransactionBloc, TransactionState>(
                builder: (context, state) {
                  if (state is TransactionLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is TransactionLoaded) {
                    final items = state.transactionsToday;
                    if (items.isEmpty) {
                      return const Text(
                        "Belum ada transaksi hari ini",
                        style: TextStyle(color: Colors.grey),
                      );
                    }
                    return Column(
                      children:
                          items.map((item) {
                            return _buildTransactionItem(item);
                          }).toList(),
                    );
                  }
                  if (state is TransactionError) {
                    return Center(child: Text("Error: ${state.message}"));
                  }
                  return const SizedBox.shrink();
                },
              ),

              const SizedBox(height: 18),

              // Bagian Kemarin (dummy dulu)
              const Text(
                'Kemarin',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff333333),
                ),
              ),
              BlocBuilder<TransactionBloc, TransactionState>(
                builder: (context, state) {
                  if (state is TransactionLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is TransactionLoaded) {
                    final items = state.transactionsYesterday;
                    if (items.isEmpty) {
                      return const Text(
                        "Belum ada transaksi hari ini",
                        style: TextStyle(color: Colors.grey),
                      );
                    }
                    return Column(
                      children:
                          items.map((item) {
                            return _buildYesterdayDummy(item);
                          }).toList(),
                    );
                  }
                  if (state is TransactionError) {
                    return Center(child: Text("Error: ${state.message}"));
                  }
                  return const SizedBox.shrink();
                },
              ),
              // _buildYesterdayDummy(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final added = await Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddPengeluaranScreen()),
          );
          if (added == true) {
            context.read<TransactionBloc>().add(LoadTransactions());
          }
        },
        backgroundColor: const Color(0xff0A97B0),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  // Widget Ringkasan

  Widget _buildSummary() {
    return BlocBuilder<TransactionBloc, TransactionState>(
      builder: (context, state) {
        if (state is TransactionLoaded) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Container(
                  height: 120,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xff0A97B0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Pengeluaranmu hari ini',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        CurrencyFormatter.format(state.totalToday ?? 0),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Container(
                  height: 120,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xff46B5A7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Pengeluaranmu bulan ini',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        CurrencyFormatter.format(state.totalMonth ?? 0),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  // Widget Kategori
  Widget _buildKategori() {
    return BlocBuilder<TransactionBloc, TransactionState>(
      builder: (context, state) {
        if (state is TransactionLoaded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pengeluaran berdasarkan kategori',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:
                      state.totalByCategory.entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ItemPengeluaranKategori(
                            kategori: entry.key,
                            total: entry.value,
                            iconPath: getCategoryIconPath(entry.key),
                          ),
                        );
                      }).toList(),
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  // Item Transaksi Hari Ini
  Widget _buildTransactionItem(item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 4),
                padding: const EdgeInsets.all(6),
                child: SvgPicture.asset(item.urlIcon ?? '', color: Colors.blue),
              ),
              const SizedBox(width: 12),
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff828282),
                ),
              ),
            ],
          ),
          Text(
            CurrencyFormatter.format(item.amount ?? 0),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xff333333),
            ),
          ),
        ],
      ),
    );
  }

  // Dummy Kemarin
  Widget _buildYesterdayDummy(item) {
    print('icon path kemarin ${item.urlIcon}');
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 4),
                padding: const EdgeInsets.all(6),
                child: SvgPicture.asset(item.urlIcon ?? '', color: Colors.blue),
              ),
              const SizedBox(width: 12),
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff828282),
                ),
              ),
            ],
          ),
          Text(
            CurrencyFormatter.format(item.amount ?? 0),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xff333333),
            ),
          ),
        ],
      ),
    );
  }
}

String getCategoryIconPath(String category) {
  // hapus "category." kalau ada
  final cleanName = category.toLowerCase().replaceAll('category.', '');

  // path asset
  return 'assets/icons/ic_$cleanName.svg';
}

class ItemPengeluaranKategori extends StatelessWidget {
  final String kategori;
  final double total;
  final String iconPath;

  const ItemPengeluaranKategori({
    super.key,
    required this.kategori,
    required this.total,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xffF2C94C),
              borderRadius: BorderRadius.circular(50),
            ),
            margin: const EdgeInsets.only(top: 8, bottom: 4),
            padding: const EdgeInsets.all(6),
            child: SvgPicture.asset(iconPath),
          ),
          const SizedBox(height: 12),
          Text(
            kategori,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Color(0xff828282),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            CurrencyFormatter.format(total ?? 0),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xff333333),
            ),
          ),
        ],
      ),
    );
  }
}
