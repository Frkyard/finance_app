import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';
import '../models/transaction_model.dart';

// ============================================================
//  DETAIL PEMASUKAN SCREEN
// ============================================================
class IncomeDetailScreen extends StatefulWidget {
  const IncomeDetailScreen({super.key});

  @override
  State<IncomeDetailScreen> createState() => _IncomeDetailScreenState();
}

class _IncomeDetailScreenState extends State<IncomeDetailScreen> {
  int _chartIdx = -1;

  final _idr = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  List<ChartSlice> get _slices => incomeSlices;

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
                  _buildTotalCard(),
                  const SizedBox(height: 16),
                  _buildCategoryList(),
                  const SizedBox(height: 16),
                  _buildChartCard(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header (Hijau/Biru) ──
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: kGreen,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 16, 20),
          child: Column(
            children: [
              // AppBar row
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Text(
                      'Detail Pemasukan',
                      style: poppins(18, Colors.white, FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
              const SizedBox(height: 8),
              // Month selector
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: 'Juni 2026',
                    isExpanded: true,
                    dropdownColor: kGreen,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: Colors.white),
                    style: poppins(13, Colors.white, FontWeight.w500),
                    items: ['Juni 2026', 'Mei 2026']
                        .map(
                            (m) => DropdownMenuItem(value: m, child: Text(m)))
                        .toList(),
                    onChanged: (_) {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Total Card ──
  Widget _buildTotalCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardDecoration(),
      child: Column(
        children: [
          Text('Total Pemasukan',
              style: poppins(13, kTextLight, FontWeight.w500)),
          const SizedBox(height: 6),
          Text(
            _idr.format(totalIncome),
            style: poppins(28, kGreen, FontWeight.w700),
          ),
        ],
      ),
    );
  }

  // ── Category Breakdown List ──
  Widget _buildCategoryList() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        children: List.generate(_slices.length, (i) {
          final s = _slices[i];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                // Color dot
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: s.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                // Category name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.label,
                          style: poppins(13, kTextDark, FontWeight.w500)),
                      const SizedBox(height: 2),
                      // Progress bar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: s.pct / 100,
                          backgroundColor: kDivider,
                          valueColor: AlwaysStoppedAnimation(s.color),
                          minHeight: 5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Amount & pct
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(_idr.format(s.value),
                        style: poppins(12, kTextDark, FontWeight.w600)),
                    Text('${s.pct.toStringAsFixed(1)}%',
                        style: poppins(11, kTextLight)),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  // ── Pie Chart ──
  Widget _buildChartCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Grafik Pemasukan',
              style: poppins(14, kTextDark, FontWeight.w600)),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: PieChart(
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
                      centerSpaceRadius: 35,
                      sectionsSpace: 3,
                      startDegreeOffset: -90,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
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
                            Text('${s.pct.toStringAsFixed(1)}%',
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
        ],
      ),
    );
  }
}
