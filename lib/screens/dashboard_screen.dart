import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';
import '../models/transaction_model.dart';
import 'income_detail_screen.dart';
import 'expense_detail_screen.dart';

// ============================================================
//  DASHBOARD SCREEN
// ============================================================
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardState();
}

class _DashboardState extends State<DashboardScreen> {
  int _chartIdx = -1;
  bool _showBal = true;

  final _idr = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  // ── Expense pie slices ──
  List<ChartSlice> get _pieSlices => expenseSlices.take(4).toList();

  // ── Recent transactions (3 terbaru) ──
  List<Transaction> get _recentTx =>
      (List<Transaction>.from(dummyTransactions)
        ..sort((a, b) => b.date.compareTo(a.date)))
          .take(3)
          .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgPage,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              child: Column(
                children: [
                  _buildBalanceCard(),
                  const SizedBox(height: 14),
                  _buildIncomeExpenseRow(),
                  const SizedBox(height: 16),
                  _buildExpenseSection(),
                  const SizedBox(height: 16),
                  _buildTransactionSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  //  HEADER
  // ============================================================
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: kPrimary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 34),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selamat Pagi, 👋',
                      style: poppins(13.5, Colors.white70, FontWeight.w400),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Freky Ardiansyah',
                      style: poppins(20, Colors.white, FontWeight.w700),
                    ),
                  ],
                ),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Material(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {},
                      splashColor: Colors.white24,
                      child: const Padding(
                        padding: EdgeInsets.all(10),
                        child: Icon(
                          Icons.notifications_outlined,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF4B4B),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  //  BALANCE CARD
  // ============================================================
  Widget _buildBalanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Total Saldo', style: poppins(13, kTextLight, FontWeight.w500)),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => setState(() => _showBal = !_showBal),
                child: Icon(
                  _showBal
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 18,
                  color: kTextLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Text(
              _showBal ? _idr.format(totalBalance) : 'Rp ••••••••',
              key: ValueKey(_showBal),
              style: poppins(28, kTextDark, FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: kGreenBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.arrow_upward_rounded,
                        size: 11, color: kGreen),
                    const SizedBox(width: 2),
                    Text('12%', style: poppins(11, kGreen, FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Text('dari bulan lalu', style: poppins(11, kTextLight)),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  //  INCOME / EXPENSE ROW
  // ============================================================
  Widget _buildIncomeExpenseRow() {
    return Row(
      children: [
        Expanded(child: _buildSummaryCard('Pemasukan', totalIncome, true)),
        const SizedBox(width: 12),
        Expanded(child: _buildSummaryCard('Pengeluaran', totalExpense, false)),
      ],
    );
  }

  Widget _buildSummaryCard(String label, double amount, bool income) {
    final color = income ? kGreen : kRed;
    final bgColor = income ? kGreenBg : kRedBg;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => income
                ? const IncomeDetailScreen()
                : const ExpenseDetailScreen(),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.22), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.07),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    income
                        ? Icons.arrow_downward_rounded
                        : Icons.arrow_upward_rounded,
                    size: 14,
                    color: color,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    style: poppins(12, kTextLight, FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              _showBal ? _idr.format(amount) : 'Rp •••••',
              style: poppins(13.5, kTextDark, FontWeight.w700),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 5),
            Text(
              'Lihat detail >',
              style: poppins(11, color, FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  //  EXPENSE PIE CHART SECTION
  // ============================================================
  Widget _buildExpenseSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Pengeluaran Bulan Ini',
                  style: poppins(14, kTextDark, FontWeight.w600)),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ExpenseDetailScreen()),
                  );
                },
                child: Text('Lihat Semua',
                    style: poppins(12, kPrimary, FontWeight.w500)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 168,
            child: Row(
              children: [
                Expanded(flex: 5, child: _buildDonutChart()),
                const SizedBox(width: 8),
                Expanded(flex: 4, child: _buildLegend()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonutChart() {
    return Stack(
      alignment: Alignment.center,
      children: [
        PieChart(
          PieChartData(
            sections: List.generate(_pieSlices.length, (i) {
              final s = _pieSlices[i];
              final hit = i == _chartIdx;
              return PieChartSectionData(
                color: s.color,
                value: s.pct,
                radius: hit ? 60 : 52,
                showTitle: false,
              );
            }),
            pieTouchData: PieTouchData(
              touchCallback: (FlTouchEvent event, PieTouchResponse? resp) {
                setState(() {
                  if (!event.isInterestedForInteractions ||
                      resp?.touchedSection == null) {
                    _chartIdx = -1;
                  } else {
                    _chartIdx = resp!.touchedSection!.touchedSectionIndex;
                  }
                });
              },
            ),
            centerSpaceRadius: 40,
            sectionsSpace: 3,
            startDegreeOffset: -90,
          ),
          swapAnimationDuration: const Duration(milliseconds: 300),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Total', style: poppins(10, kTextLight, FontWeight.w400)),
            const SizedBox(height: 2),
            Text(
              _idr.format(totalExpense),
              style: poppins(8.5, kTextDark, FontWeight.w700),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLegend() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(_pieSlices.length, (i) {
        final s = _pieSlices[i];
        final sel = i == _chartIdx;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: sel
              ? const EdgeInsets.symmetric(horizontal: 6, vertical: 3)
              : EdgeInsets.zero,
          decoration: sel
              ? BoxDecoration(
                  color: s.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(7),
                )
              : null,
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: s.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  s.label,
                  style: poppins(
                    11,
                    kTextDark,
                    sel ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
              Text(
                '${s.pct.toStringAsFixed(0)}%',
                style: poppins(
                  11,
                  sel ? s.color : kTextDark,
                  FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ============================================================
  //  RECENT TRANSACTIONS SECTION
  // ============================================================
  Widget _buildTransactionSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Transaksi Terbaru',
                  style: poppins(14, kTextDark, FontWeight.w600)),
              GestureDetector(
                onTap: () {},
                child: Text('Lihat Semua',
                    style: poppins(12, kPrimary, FontWeight.w500)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...List.generate(_recentTx.length, (i) {
            return Column(
              children: [
                _buildTxItem(_recentTx[i]),
                if (i < _recentTx.length - 1)
                  const Divider(
                    color: kDivider,
                    height: 1,
                    thickness: 1,
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTxItem(Transaction tx) {
    final amountStr = '${tx.isIncome ? '+' : '-'}${_idr.format(tx.amount)}';
    final amountColor = tx.isIncome ? kGreen : kRed;
    final dateStr = _formatTxDate(tx.date);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: tx.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(tx.icon, color: tx.color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx.name,
                    style: poppins(13, kTextDark, FontWeight.w600)),
                const SizedBox(height: 2),
                Text(dateStr, style: poppins(11, kTextLight)),
              ],
            ),
          ),
          Text(amountStr, style: poppins(13, amountColor, FontWeight.w700)),
        ],
      ),
    );
  }

  String _formatTxDate(DateTime d) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final txDay = DateTime(d.year, d.month, d.day);

    if (txDay == today) {
      return 'Hari ini, ${DateFormat('HH:mm').format(d)}';
    } else if (txDay == today.subtract(const Duration(days: 1))) {
      return 'Kemarin, ${DateFormat('HH:mm').format(d)}';
    }
    return DateFormat('dd MMMM yyyy', 'id_ID').format(d);
  }
}