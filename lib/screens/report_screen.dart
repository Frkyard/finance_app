import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';
import '../models/transaction_model.dart';

// ============================================================
//  LAPORAN SCREEN
// ============================================================
class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int _chartIdx = -1;

  final _idr = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  List<ChartSlice> get _slices => expenseSlices;
  double get _selisih => totalIncome - totalExpense;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgPage,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0.5,
        title: Text('Laporan',
            style: poppins(18, kTextDark, FontWeight.w600)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        child: Column(
          children: [
            // ── Month selector ──
            _buildMonthSelector(),
            const SizedBox(height: 16),

            // ── Ringkasan ──
            _buildSummaryCard(),
            const SizedBox(height: 16),

            // ── Pengeluaran Berdasarkan Kategori ──
            _buildCategoryCard(),
            const SizedBox(height: 16),

            // ── Tren Pengeluaran 6 Bulan ──
            _buildTrendCard(),
          ],
        ),
      ),
    );
  }

  // ── Month Selector ──
  Widget _buildMonthSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: kPrimary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: 'Juni 2026',
          isExpanded: true,
          dropdownColor: kPrimary,
          icon: const Icon(Icons.keyboard_arrow_down_rounded,
              color: Colors.white),
          style: poppins(14, Colors.white, FontWeight.w500),
          items: ['Juni 2026', 'Mei 2026', 'April 2026']
              .map((m) => DropdownMenuItem(value: m, child: Text(m)))
              .toList(),
          onChanged: (_) {},
        ),
      ),
    );
  }

  // ── Ringkasan ──
  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ringkasan',
              style: poppins(15, kTextDark, FontWeight.w600)),
          const SizedBox(height: 14),
          _summaryRow(
              Colors.green, 'Pemasukan', _idr.format(totalIncome)),
          const SizedBox(height: 10),
          _summaryRow(kRed, 'Pengeluaran', _idr.format(totalExpense)),
          const SizedBox(height: 10),
          _summaryRow(kPrimary, 'Selisih', _idr.format(_selisih)),
        ],
      ),
    );
  }

  Widget _summaryRow(Color dotColor, String label, String value) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
            child: Text(label,
                style: poppins(13, kTextMedium, FontWeight.w400))),
        Text(value, style: poppins(13, kTextDark, FontWeight.w600)),
      ],
    );
  }

  // ── Pengeluaran Berdasarkan Kategori ──
  Widget _buildCategoryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pengeluaran Berdasarkan Kategori',
              style: poppins(14, kTextDark, FontWeight.w600)),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: Row(
              children: [
                // Donut
                Expanded(
                  flex: 5,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          sections: List.generate(_slices.length, (i) {
                            final s = _slices[i];
                            final hit = i == _chartIdx;
                            return PieChartSectionData(
                              color: s.color,
                              value: s.pct,
                              radius: hit ? 55 : 48,
                              showTitle: false,
                            );
                          }),
                          pieTouchData: PieTouchData(
                            touchCallback: (FlTouchEvent event,
                                PieTouchResponse? resp) {
                              setState(() {
                                if (!event.isInterestedForInteractions ||
                                    resp?.touchedSection == null) {
                                  _chartIdx = -1;
                                } else {
                                  _chartIdx = resp!
                                      .touchedSection!.touchedSectionIndex;
                                }
                              });
                            },
                          ),
                          centerSpaceRadius: 38,
                          sectionsSpace: 3,
                          startDegreeOffset: -90,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Total',
                              style:
                                  poppins(10, kTextLight, FontWeight.w400)),
                          Text(
                            _idr.format(totalExpense),
                            style:
                                poppins(9, kTextDark, FontWeight.w700),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Legend
                Expanded(
                  flex: 5,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_slices.length, (i) {
                      final s = _slices[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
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
                              child: Text(s.label,
                                  style: poppins(11, kTextDark)),
                            ),
                            Text('${s.pct.toStringAsFixed(0)}%',
                                style: poppins(
                                    11, kTextDark, FontWeight.w600)),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Detail amounts
          ...List.generate(_slices.length, (i) {
            final s = _slices[i];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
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
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(s.label,
                          style: poppins(12, kTextMedium))),
                  Text(_idr.format(s.value),
                      style: poppins(12, kTextDark, FontWeight.w600)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ── Tren Pengeluaran 6 Bulan ──
  Widget _buildTrendCard() {
    final maxY = monthlyTrend
        .map((m) => m['amount'] as double)
        .reduce((a, b) => a > b ? a : b);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tren Pengeluaran (6 Bulan Terakhir)',
              style: poppins(14, kTextDark, FontWeight.w600)),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxY * 1.3,
                barGroups: List.generate(monthlyTrend.length, (i) {
                  final amount = monthlyTrend[i]['amount'] as double;
                  return BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: amount,
                        color: kPrimary,
                        width: 28,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                      ),
                    ],
                  );
                }),
                titlesData: FlTitlesData(
                  show: true,
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final idx = value.toInt();
                        if (idx >= 0 && idx < monthlyTrend.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              monthlyTrend[idx]['month'] as String,
                              style: poppins(10, kTextLight, FontWeight.w500),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                      reservedSize: 28,
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 45,
                      interval: maxY / 4,
                      getTitlesWidget: (value, meta) {
                        if (value == 0) return const SizedBox.shrink();
                        String label;
                        if (value >= 1000000) {
                          label = '${(value / 1000000).toStringAsFixed(1)} jt';
                        } else {
                          label = '${(value / 1000).toStringAsFixed(0)} rb';
                        }
                        return Text(
                          label,
                          style: poppins(9, kTextLight),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: maxY / 4,
                  getDrawingHorizontalLine: (_) => const FlLine(
                    color: kDivider,
                    strokeWidth: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
