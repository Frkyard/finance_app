import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

// ============================================================
//  TAMBAH TRANSAKSI SCREEN
// ============================================================
class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  bool _isExpense = true;
  String _selectedCategory = 'Makanan';
  DateTime _selectedDate = DateTime(2026, 6, 22);
  final _nominalController = TextEditingController();
  final _catatanController = TextEditingController();


  final _expenseCategories = [
    'Makanan',
    'Transport',
    'Tagihan',
    'Belanja',
    'Lainnya',
  ];
  final _incomeCategories = [
    'Gaji',
    'Freelance',
    'Bonus',
    'Jual Barang',
    'Investasi',
  ];

  List<String> get _categories =>
      _isExpense ? _expenseCategories : _incomeCategories;

  @override
  void dispose() {
    _nominalController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgPage,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Tambah Transaksi',
          style: poppins(18, kTextDark, FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Jenis Transaksi ──
            Text('Jenis Transaksi',
                style: poppins(14, kTextDark, FontWeight.w600)),
            const SizedBox(height: 10),
            _buildToggle(),
            const SizedBox(height: 24),

            // ── Nominal ──
            Text('Nominal',
                style: poppins(14, kTextDark, FontWeight.w600)),
            const SizedBox(height: 10),
            _buildNominalField(),
            const SizedBox(height: 24),

            // ── Kategori ──
            Text('Kategori',
                style: poppins(14, kTextDark, FontWeight.w600)),
            const SizedBox(height: 10),
            _buildCategoryDropdown(),
            const SizedBox(height: 24),

            // ── Tanggal ──
            Text('Tanggal',
                style: poppins(14, kTextDark, FontWeight.w600)),
            const SizedBox(height: 10),
            _buildDatePicker(),
            const SizedBox(height: 24),

            // ── Catatan ──
            Text('Catatan (Opsional)',
                style: poppins(14, kTextDark, FontWeight.w600)),
            const SizedBox(height: 10),
            _buildNotesField(),
            const SizedBox(height: 36),

            // ── Tombol Simpan ──
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Simpan Transaksi',
                  style: poppins(16, Colors.white, FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ── Toggle Pengeluaran / Pemasukan ──
  Widget _buildToggle() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kDivider),
      ),
      child: Row(
        children: [
          _toggleTab('Pengeluaran', true),
          _toggleTab('Pemasukan', false),
        ],
      ),
    );
  }

  Widget _toggleTab(String label, bool isExpenseTab) {
    final sel = _isExpense == isExpenseTab;
    final color = isExpenseTab ? kRed : kGreen;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _isExpense = isExpenseTab;
            _selectedCategory = _categories.first;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(4),
          decoration: sel
              ? BoxDecoration(
                  color: isExpenseTab ? kRedBg : kGreenBg,
                  borderRadius: BorderRadius.circular(11),
                )
              : null,
          alignment: Alignment.center,
          child: Text(
            label,
            style: poppins(
              14,
              sel ? color : kTextLight,
              sel ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // ── Nominal field ──
  Widget _buildNominalField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kDivider),
      ),
      child: TextField(
        controller: _nominalController,
        keyboardType: TextInputType.number,
        style: poppins(24, kTextDark, FontWeight.w700),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: 'Rp 0',
          hintStyle: poppins(24, kTextLight, FontWeight.w700),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Icon(Icons.payments_outlined, color: kTextLight, size: 24),
          ),
          prefixIconConstraints:
              const BoxConstraints(minWidth: 0, minHeight: 0),
        ),
      ),
    );
  }

  // ── Category dropdown ──
  Widget _buildCategoryDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kDivider),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: kTextLight),
          style: poppins(14, kTextDark, FontWeight.w500),
          items: _categories.map((c) {
            final iconData = kCategoryIcons[c] ?? Icons.category_rounded;
            final iconColor = kCategoryColors[c] ?? kSlate;
            return DropdownMenuItem(
              value: c,
              child: Row(
                children: [
                  Icon(iconData, size: 20, color: iconColor),
                  const SizedBox(width: 12),
                  Text(c),
                ],
              ),
            );
          }).toList(),
          onChanged: (v) {
            if (v != null) setState(() => _selectedCategory = v);
          },
        ),
      ),
    );
  }

  // ── Date picker ──
  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime(2024),
          lastDate: DateTime(2030),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.light(primary: kPrimary),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) setState(() => _selectedDate = picked);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kDivider),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today_rounded,
                size: 20, color: kTextLight),
            const SizedBox(width: 12),
            Text(
              DateFormat('dd MMMM yyyy', 'id_ID').format(_selectedDate),
              style: poppins(14, kTextDark, FontWeight.w500),
            ),
            const Spacer(),
            const Icon(Icons.keyboard_arrow_down_rounded,
                color: kTextLight),
          ],
        ),
      ),
    );
  }

  // ── Notes field ──
  Widget _buildNotesField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kDivider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TextField(
            controller: _catatanController,
            maxLength: 100,
            maxLines: 3,
            minLines: 2,
            style: poppins(14, kTextDark),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: 'Tulis catatan transaksi...',
              hintStyle: poppins(14, kTextLight),
              counterText: '',
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              '${_catatanController.text.length}/100',
              style: poppins(11, kTextLight),
            ),
          ),
        ],
      ),
    );
  }
}
