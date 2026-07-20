import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';
import '../models/transaction_model.dart';

// ============================================================
//  RIWAYAT TRANSAKSI SCREEN
// ============================================================
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _searchQuery = '';
  String _selectedMonth = 'Juni 2026';

  final _idr = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  // ── Grouped transactions ──
  Map<String, List<Transaction>> get _groupedTx {
    final filtered = dummyTransactions.where((t) {
      if (_searchQuery.isEmpty) return true;
      return t.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          t.category.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    final Map<String, List<Transaction>> map = {};
    for (final tx in filtered) {
      final key = DateFormat('dd MMMM yyyy', 'id_ID').format(tx.date);
      map.putIfAbsent(key, () => []).add(tx);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgPage,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0.5,
        title: Text(
          'Riwayat Transaksi',
          style: poppins(18, kTextDark, FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_rounded, color: kTextDark),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Search & Filter Bar ──
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              children: [
                // Search field
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: kBgPage,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    onChanged: (v) => setState(() => _searchQuery = v),
                    style: poppins(14, kTextDark),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Cari transaksi...',
                      hintStyle: poppins(14, kTextLight),
                      prefixIcon:
                          const Icon(Icons.search, size: 20, color: kTextLight),
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Month filter
                Row(
                  children: [
                    _monthChip('Juni 2026'),
                  ],
                ),
              ],
            ),
          ),
          // ── Transaction List ──
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: _groupedTx.entries.map((entry) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date header
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: Text(
                        entry.key,
                        style: poppins(13, kTextMedium, FontWeight.w600),
                      ),
                    ),
                    // Transactions for this date
                    Container(
                      decoration: cardDecoration(radius: 16),
                      child: Column(
                        children: List.generate(entry.value.length, (i) {
                          return Column(
                            children: [
                              _buildTxItem(entry.value[i]),
                              if (i < entry.value.length - 1)
                                const Divider(
                                    height: 1, color: kDivider, indent: 66),
                            ],
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _monthChip(String label) {
    final sel = _selectedMonth == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedMonth = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: sel ? kPrimary : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: sel ? kPrimary : kDivider),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.calendar_month_rounded,
              size: 16,
              color: sel ? Colors.white : kTextLight,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: poppins(
                  12, sel ? Colors.white : kTextDark, FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTxItem(Transaction tx) {
    final amountStr = '${tx.isIncome ? '+' : '-'}${_idr.format(tx.amount)}';
    final amountColor = tx.isIncome ? kGreen : kRed;
    final timeStr = DateFormat('HH:mm').format(tx.date);
    final noteStr = tx.notes != null ? ' • ${tx.notes}' : ' • Tunai';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          // Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: tx.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(tx.icon, color: tx.color, size: 22),
          ),
          const SizedBox(width: 12),
          // Name + time
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx.name,
                    style: poppins(13, kTextDark, FontWeight.w600)),
                const SizedBox(height: 2),
                Text(
                  '$timeStr$noteStr',
                  style: poppins(11, kTextLight),
                ),
              ],
            ),
          ),
          // Amount
          Text(amountStr,
              style: poppins(13, amountColor, FontWeight.w700)),
        ],
      ),
    );
  }
}
