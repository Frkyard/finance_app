import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

// ============================================================
//  TRANSACTION MODEL
// ============================================================
class Transaction {
  final String name;
  final String category;
  final double amount;
  final DateTime date;
  final bool isIncome;
  final String? notes;
  final IconData icon;
  final Color color;

  const Transaction({
    required this.name,
    required this.category,
    required this.amount,
    required this.date,
    required this.isIncome,
    this.notes,
    required this.icon,
    required this.color,
  });
}

// ============================================================
//  CHART SLICE MODEL
// ============================================================
class ChartSlice {
  final String label;
  final double value;
  final double pct;
  final Color color;

  const ChartSlice({
    required this.label,
    required this.value,
    required this.pct,
    required this.color,
  });
}

// ============================================================
//  DUMMY DATA
// ============================================================
final List<Transaction> dummyTransactions = [
  Transaction(
    name: 'Makan Siang',
    category: 'Makanan',
    amount: 25000,
    date: DateTime(2026, 6, 22, 12, 30),
    isIncome: false,
    icon: Icons.restaurant_rounded,
    color: kRed,
  ),
  Transaction(
    name: 'Bensin',
    category: 'Transport',
    amount: 50000,
    date: DateTime(2026, 6, 21, 18, 45),
    isIncome: false,
    icon: Icons.local_gas_station_rounded,
    color: kOrange,
  ),
  Transaction(
    name: 'Gaji Bulanan',
    category: 'Gaji',
    amount: 1500000,
    date: DateTime(2026, 6, 20),
    isIncome: true,
    icon: Icons.account_balance_wallet_rounded,
    color: kGreen,
  ),
  Transaction(
    name: 'Internet',
    category: 'Tagihan',
    amount: 150000,
    date: DateTime(2026, 6, 19, 21, 10),
    isIncome: false,
    notes: 'Transfer',
    icon: Icons.wifi_rounded,
    color: kPurple,
  ),
  Transaction(
    name: 'Listrik',
    category: 'Tagihan',
    amount: 120000,
    date: DateTime(2026, 6, 18, 16, 20),
    isIncome: false,
    notes: 'Transfer',
    icon: Icons.bolt_rounded,
    color: kPurple,
  ),
  Transaction(
    name: 'Freelance',
    category: 'Freelance',
    amount: 600000,
    date: DateTime(2026, 6, 17),
    isIncome: true,
    icon: Icons.laptop_mac_rounded,
    color: kGreen,
  ),
  Transaction(
    name: 'Bonus',
    category: 'Bonus',
    amount: 300000,
    date: DateTime(2026, 6, 15),
    isIncome: true,
    icon: Icons.card_giftcard_rounded,
    color: kOrange,
  ),
  Transaction(
    name: 'Jual Barang',
    category: 'Jual Barang',
    amount: 200000,
    date: DateTime(2026, 6, 14),
    isIncome: true,
    icon: Icons.storefront_rounded,
    color: kPurple,
  ),
  Transaction(
    name: 'Investasi',
    category: 'Investasi',
    amount: 100000,
    date: DateTime(2026, 6, 12),
    isIncome: true,
    icon: Icons.trending_up_rounded,
    color: kSlate,
  ),
  Transaction(
    name: 'Belanja Bulanan',
    category: 'Belanja',
    amount: 350000,
    date: DateTime(2026, 6, 10),
    isIncome: false,
    icon: Icons.shopping_bag_rounded,
    color: kGreen,
  ),
  Transaction(
    name: 'Makan Malam',
    category: 'Makanan',
    amount: 45000,
    date: DateTime(2026, 6, 9, 19, 0),
    isIncome: false,
    icon: Icons.restaurant_rounded,
    color: kRed,
  ),
  Transaction(
    name: 'Grab',
    category: 'Transport',
    amount: 35000,
    date: DateTime(2026, 6, 8, 8, 30),
    isIncome: false,
    icon: Icons.directions_car_rounded,
    color: kOrange,
  ),
  Transaction(
    name: 'Snack',
    category: 'Makanan',
    amount: 15000,
    date: DateTime(2026, 6, 7, 15, 0),
    isIncome: false,
    icon: Icons.restaurant_rounded,
    color: kRed,
  ),
  Transaction(
    name: 'Pulsa',
    category: 'Tagihan',
    amount: 50000,
    date: DateTime(2026, 6, 5),
    isIncome: false,
    icon: Icons.phone_android_rounded,
    color: kPurple,
  ),
  Transaction(
    name: 'Parkir',
    category: 'Transport',
    amount: 10000,
    date: DateTime(2026, 6, 4, 12, 0),
    isIncome: false,
    icon: Icons.local_parking_rounded,
    color: kOrange,
  ),
];

// ============================================================
//  DATA HELPERS
// ============================================================

/// Total pemasukan
double get totalIncome =>
    dummyTransactions.where((t) => t.isIncome).fold(0, (s, t) => s + t.amount);

/// Total pengeluaran
double get totalExpense =>
    dummyTransactions.where((t) => !t.isIncome).fold(0, (s, t) => s + t.amount);

/// Saldo
double get totalBalance => totalIncome - totalExpense;

// ── Expense Slices ──
List<ChartSlice> get expenseSlices {
  final expenses = dummyTransactions.where((t) => !t.isIncome).toList();
  final total = expenses.fold<double>(0, (s, t) => s + t.amount);
  final Map<String, double> map = {};
  for (final t in expenses) {
    map[t.category] = (map[t.category] ?? 0) + t.amount;
  }
  return map.entries.map((e) {
    return ChartSlice(
      label: e.key,
      value: e.value,
      pct: (e.value / total * 100),
      color: kCategoryColors[e.key] ?? kSlate,
    );
  }).toList()
    ..sort((a, b) => b.value.compareTo(a.value));
}

// ── Income Slices ──
List<ChartSlice> get incomeSlices {
  final incomes = dummyTransactions.where((t) => t.isIncome).toList();
  final total = incomes.fold<double>(0, (s, t) => s + t.amount);
  final Map<String, double> map = {};
  for (final t in incomes) {
    map[t.category] = (map[t.category] ?? 0) + t.amount;
  }
  return map.entries.map((e) {
    return ChartSlice(
      label: e.key,
      value: e.value,
      pct: (e.value / total * 100),
      color: kCategoryColors[e.key] ?? kSlate,
    );
  }).toList()
    ..sort((a, b) => b.value.compareTo(a.value));
}

// ── Monthly trend data (6 bulan terakhir) ──
final List<Map<String, dynamic>> monthlyTrend = [
  {'month': 'Jan', 'amount': 800000.0},
  {'month': 'Feb', 'amount': 950000.0},
  {'month': 'Mar', 'amount': 750000.0},
  {'month': 'Apr', 'amount': 1100000.0},
  {'month': 'Mei', 'amount': 1350000.0},
  {'month': 'Jun', 'amount': 850000.0},
];
