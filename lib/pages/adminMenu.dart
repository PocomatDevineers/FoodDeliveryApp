import 'package:flutter/material.dart';

import 'adminDashboard.dart';
import 'adminOrder.dart';
import 'adminTable.dart';
import 'menuAdd.dart';

const Color _kBg = Color(0xFFFFF4E3);
const Color _kCard = Colors.white;
const Color _kRed = Color(0xFFC8101A);
const Color _kTitleRed = Color(0xFFB3121C);
const Color _kText = Color(0xFF2B1A17);
const Color _kGrey = Color(0xFF8A8480);

const Color _kGreenText = Color(0xFF2E7D32);
const Color _kOrangeText = Color(0xFFD97724);
const Color _kRedText = Color(0xFFC8101A);

const Color _kIconBox = Color(0xFFF5E6CF); // beige square behind each icon
const Color _kToggleOn = Color(0xFF3E7B3A);
const Color _kToggleOff = Color(0xFF9A8D88);

// Script font for the "Menu" title. Same font name as the dashboard page;
// it has to be registered in pubspec.yaml, or Flutter falls back to the
// default font.
const String? _kScriptFont = 'KaushanScript';

class _MenuItem {
  final IconData icon;
  final String name;
  final String category;
  final int price; // in Rs
  final int stock; // units left
  bool available; // the switch: ON = customers can order it

  _MenuItem(
    this.icon,
    this.name,
    this.category,
    this.price,
    this.stock,
    this.available,
  );
}

class AdminMenuPage extends StatefulWidget {
  const AdminMenuPage({super.key});

  @override
  State<AdminMenuPage> createState() => _AdminMenuPageState();
}

class _AdminMenuPageState extends State<AdminMenuPage> {
  // This page is the "Menu" tab. It never changes, so it is a constant.
  static const int _selectedNav = 3;

  // Sample data copied from the reference. Replace with your real menu.
  final List<_MenuItem> _items = [
    _MenuItem(Icons.lunch_dining_outlined, 'Chicken Momo', 'Momo', 220, 24, true),
    _MenuItem(Icons.lunch_dining_outlined, 'Veg Momo', 'Momo', 180, 18, true),
    _MenuItem(Icons.lunch_dining_outlined, 'Ham Burger', 'Burgers', 350, 12, true),
    _MenuItem(Icons.layers_outlined, 'Club Sandwich', 'Snacks', 280, 0, false),
    _MenuItem(Icons.local_drink_outlined, 'Oreo Shake', 'Drinks', 350, 30, true),
    _MenuItem(Icons.local_drink_outlined, 'Lemon Soda', 'Drinks', 350, 3, true),
    _MenuItem(Icons.donut_large_outlined, 'Chocolate Donut', 'Desserts', 150, 0, false),
    _MenuItem(Icons.eco_outlined, 'Tofu Momo', 'Vegan', 200, 15, true),
  ];

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildTopBar(w),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(
                  w * 0.04,
                  w * 0.033,
                  w * 0.04,
                  w * 0.04,
                ),
                itemCount: _items.length,
                separatorBuilder: (context, i) => SizedBox(height: w * 0.022),
                itemBuilder: (context, i) => _buildRow(w, _items[i]),
              ),
            ),
            _buildBottomNav(w),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // TOP BAR: script title, Add Item button, helper line
  // ---------------------------------------------------------------------------
  Widget _buildTopBar(double w) {
    return Padding(
      padding: EdgeInsets.fromLTRB(w * 0.04, w * 0.03, w * 0.04, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Menu',
                  style: TextStyle(
                    fontFamily: _kScriptFont,
                    color: _kTitleRed,
                    fontSize: w * 0.1,
                    height: 1.0, // script fonts have tall line boxes
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddItemPage()
                    ),
                  );
                },
                child: Container(
                  height: w * 0.092,
                  padding: EdgeInsets.symmetric(horizontal: w * 0.035),
                  decoration: BoxDecoration(
                    color: _kRed,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, color: Colors.white, size: w * 0.04),
                      SizedBox(width: w * 0.012),
                      Text(
                        'Add Item',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: w * 0.033,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: w * 0.04),
          Text(
            'Switch ON = customers can order it. Switch OFF = sold out.',
            style: TextStyle(color: _kGrey, fontSize: w * 0.0305),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // ONE MENU ROW
  // ---------------------------------------------------------------------------
  Widget _buildRow(double w, _MenuItem item) {
    final Color statusColor = item.available ? _kGreenText : _kRedText;
    final String statusText = item.available ? 'Available' : 'Sold out';

    final String stockText;
    final Color stockColor;
    if (item.stock == 0) {
      stockText = 'Out of stock';
      stockColor = _kRedText;
    } else if (item.stock <= 3) {
      stockText = 'Only ${item.stock} left';
      stockColor = _kOrangeText;
    } else {
      stockText = '${item.stock} in stock';
      stockColor = _kGreenText;
    }

    return Container(
      padding: EdgeInsets.fromLTRB(w * 0.033, w * 0.026, w * 0.03, w * 0.026),
      decoration: BoxDecoration(
        color: _kCard,
        borderRadius: BorderRadius.circular(w * 0.05),
        boxShadow: [
          BoxShadow(
            color: const Color(0x0F000000), // 6% black
            blurRadius: w * 0.02,
            offset: Offset(0, w * 0.006),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon box
          Container(
            width: w * 0.11,
            height: w * 0.11,
            decoration: BoxDecoration(
              color: _kIconBox,
              borderRadius: BorderRadius.circular(w * 0.03),
            ),
            child: Icon(item.icon, color: _kRed, size: w * 0.05),
          ),
          SizedBox(width: w * 0.03),

          // Name + "category · status"
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _kText,
                    fontSize: w * 0.0386,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: w * 0.006),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '${item.category} · '),
                      TextSpan(
                        text: statusText,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _kGrey,
                    fontSize: w * 0.0275,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: w * 0.02),

          // Price + stock
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Rs ${item.price}',
                style: TextStyle(
                  color: _kTitleRed,
                  fontSize: w * 0.0386,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: w * 0.006),
              Text(
                stockText,
                style: TextStyle(
                  color: stockColor,
                  fontSize: w * 0.0275,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(width: w * 0.025),

          _Toggle(
            w: w,
            value: item.available,
            label: '${item.name} available',
            onChanged: (v) => setState(() => item.available = v),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // BOTTOM NAV BAR (same look and sizes as the admin dashboard)
  // ---------------------------------------------------------------------------
  Widget _buildBottomNav(double w) {
    const items = [
      [Icons.grid_view_rounded, 'Dashboard'],
      [Icons.receipt_long_outlined, 'Orders'],
      [Icons.table_restaurant, 'Tables'],
      [Icons.menu_book_outlined, 'Menu'],
    ];

    return Container(
      color: _kBg,
      padding: EdgeInsets.only(
        left: w * 0.045,
        right: w * 0.045,
        top: w * 0.015,
        bottom: w * 0.025,
      ),
      child: SafeArea(
        top: false,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.025,
            vertical: w * 0.012,
          ),
          decoration: BoxDecoration(
            color: _kRed,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final bool selected = i == _selectedNav;
              final Color color =
                  selected ? const Color(0xFFFFC94D) : Colors.white;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (i == _selectedNav) return;

                    final Widget page;
                    if (i == 0) {
                      page = const AdminDashboardPage();
                    } else if (i == 1) {
                      page = const OrdersPage();
                    } else {
                      page = const TablesPage();
                    }
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => page),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: w * 0.012),
                    decoration: selected
                        ? BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(w * 0.035),
                          )
                        : null,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          items[i][0] as IconData,
                          color: color,
                          size: w * 0.055,
                        ),
                        SizedBox(height: w * 0.004),
                        Text(
                          items[i][1] as String,
                          style: TextStyle(
                            color: color,
                            fontSize: w * 0.024,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// TOGGLE: green when ON, grey-brown when OFF, white thumb that slides.
/// Built by hand (not Material's Switch) so the track and thumb sizes match
/// the reference exactly.
/// ---------------------------------------------------------------------------
class _Toggle extends StatelessWidget {
  const _Toggle({
    required this.w,
    required this.value,
    required this.label,
    required this.onChanged,
  });

  final double w;
  final bool value;
  final String label; // read out by screen readers
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      toggled: value,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onChanged(!value),
        child: Padding(
          // Extra space around the 34 x 20 switch so it is easier to hit.
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.01,
            vertical: w * 0.02,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: w * 0.125,
            height: w * 0.074,
            padding: EdgeInsets.all(w * 0.0075),
            decoration: BoxDecoration(
              color: value ? _kToggleOn : _kToggleOff,
              borderRadius: BorderRadius.circular(50),
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 180),
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: w * 0.059,
                height: w * 0.059,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x26000000), // 15% black
                      blurRadius: w * 0.008,
                      offset: Offset(0, w * 0.003),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}