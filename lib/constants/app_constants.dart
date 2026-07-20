import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ============================================================
//  WARNA UTAMA (sesuai desain)
// ============================================================
const Color kPrimary      = Color(0xFF2563EB);
const Color kPrimaryDark  = Color(0xFF1C4FD1);
const Color kPrimaryLight = Color(0xFFEEF4FF);

const Color kGreen        = Color(0xFF1C8981);
const Color kGreenBg      = Color(0xFFE6F5F3);

const Color kRed          = Color(0xFFEF4444);
const Color kRedBg        = Color(0xFFFEECEC);

const Color kOrange       = Color(0xFFF59E0B);
const Color kOrangeBg     = Color(0xFFFFF8EB);

const Color kPurple       = Color(0xFF8B5CF6);
const Color kPurpleBg     = Color(0xFFF3EFFE);

const Color kSlate        = Color(0xFF6471B8);
const Color kSlateBg      = Color(0xFFEEF0F8);

const Color kBgPage       = Color(0xFFF1F5F9);
const Color kTextDark     = Color(0xFF1A1A2E);
const Color kTextMedium   = Color(0xFF64748B);
const Color kTextLight    = Color(0xFF94A3B8);
const Color kDivider      = Color(0xFFE2E8F0);
const Color kCardWhite    = Colors.white;

// ============================================================
//  KATEGORI WARNA
// ============================================================
const Map<String, Color> kCategoryColors = {
  'Makanan':   Color(0xFFEF4444),
  'Transport': Color(0xFFF59E0B),
  'Tagihan':   Color(0xFF8B5CF6),
  'Belanja':   Color(0xFF1C8981),
  'Lainnya':   Color(0xFF6471B8),
  'Gaji':      Color(0xFF2563EB),
  'Freelance': Color(0xFF1C8981),
  'Bonus':     Color(0xFFF59E0B),
  'Jual Barang': Color(0xFF8B5CF6),
  'Investasi': Color(0xFF6471B8),
};

const Map<String, IconData> kCategoryIcons = {
  'Makanan':     Icons.restaurant_rounded,
  'Transport':   Icons.directions_car_rounded,
  'Tagihan':     Icons.receipt_long_rounded,
  'Belanja':     Icons.shopping_bag_rounded,
  'Lainnya':     Icons.more_horiz_rounded,
  'Gaji':        Icons.account_balance_wallet_rounded,
  'Freelance':   Icons.laptop_mac_rounded,
  'Bonus':       Icons.card_giftcard_rounded,
  'Jual Barang': Icons.storefront_rounded,
  'Investasi':   Icons.trending_up_rounded,
  'Internet':    Icons.wifi_rounded,
  'Listrik':     Icons.bolt_rounded,
  'Bensin':      Icons.local_gas_station_rounded,
};

// ============================================================
//  TEXT STYLE HELPER
// ============================================================
TextStyle poppins(
  double size,
  Color color, [
  FontWeight weight = FontWeight.w400,
]) =>
    GoogleFonts.poppins(fontSize: size, color: color, fontWeight: weight);

// ============================================================
//  CARD DECORATION
// ============================================================
BoxDecoration cardDecoration({double radius = 20}) => BoxDecoration(
      color: kCardWhite,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ],
    );
