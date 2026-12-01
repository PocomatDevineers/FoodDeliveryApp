import 'dart:math' as math;
import 'adminMenu.dart';

import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------------
/// Palette sampled from the reference image
/// ---------------------------------------------------------------------------
class _Palette {
  static const background = Color(0xFFFFF4E5); // screen cream
  static const photoFill = Color(0xFFFBE9D3); // add-photo box fill
  static const red = Color(0xFFB3172B); // title, dashed border, selected chip
  static const ink = Color(0xFF3B1C1A); // dark brown text
  static const hint = Color(0xFF9A8F86); // placeholder text
  static const subtle = Color(0xFF8A7A70); // helper text
  static const fieldBorder = Color(0xFFEADBC8); // input border
  static const green = Color(0xFF3B7D4C); // save button / switch
  static const cancelFill = Color(0xFFEEE4DC); // cancel button
  static const white = Colors.white;
}

/// ---------------------------------------------------------------------------
/// Reference design size (in the reference image's own pixels).
/// Every dimension below is written in reference pixels and multiplied by a
/// scale factor `s`, so proportions stay identical on every screen size.
/// ---------------------------------------------------------------------------
const double _designWidth = 275;
const double _designHeight = 490; // content height below the status bar

class AddItemPage extends StatefulWidget {
  const AddItemPage({super.key, this.bottomNavigationBar});

  /// The reference shows no bottom nav. If your other pages use one, pass the
  /// same widget here (e.g. `AppBottomNav(currentIndex: 2)`).
  final Widget? bottomNavigationBar;

  @override
  State<AddItemPage> createState() => _AddItemPageState();
}

class _AddItemPageState extends State<AddItemPage> {
  static const _categories = [
    'Momo',
    'Burgers',
    'Vegan',
    'Drinks',
    'Desserts',
    'Snacks',
  ];

  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();

  String _selectedCategory = 'Momo';
  bool _available = true;

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _onSave() {
    // TODO: connect to your save logic.
    debugPrint('Save: ${_nameController.text}, $_selectedCategory, '
        '${_priceController.text}, ${_quantityController.text}, $_available');
  }

  void _onAddPhoto() {
    // TODO: open image picker here.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _Palette.background,
      bottomNavigationBar: widget.bottomNavigationBar,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) {
            final s = math.min(
              c.maxWidth / _designWidth,
              c.maxHeight / _designHeight,
            );
            // Keep fixed proportions regardless of the user's font scale.
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.noScaling),
              child: Padding(
                padding: EdgeInsets.fromLTRB(13 * s, 22 * s, 13 * s, 15 * s),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Title(s: s),
                    SizedBox(height: 12 * s),
                    _AddPhotoBox(s: s, onTap: _onAddPhoto),
                    SizedBox(height: 12 * s),
                    _FieldLabel('Item name', s: s),
                    SizedBox(height: 2 * s),
                    _RoundedTextField(
                      s: s,
                      height: 28,
                      controller: _nameController,
                      hint: 'e.g. Chicken Momo',
                    ),
                    SizedBox(height: 11 * s),
                    _FieldLabel('Category', s: s),
                    SizedBox(height: 2 * s),
                    _CategoryChips(
                      s: s,
                      categories: _categories,
                      selected: _selectedCategory,
                      onSelected: (v) => setState(() => _selectedCategory = v),
                    ),
                    SizedBox(height: 7 * s),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _LabeledField(
                            s: s,
                            label: 'Price (Rs)',
                            hint: 'e.g. 220',
                            controller: _priceController,
                          ),
                        ),
                        SizedBox(width: 10 * s),
                        Expanded(
                          child: _LabeledField(
                            s: s,
                            label: 'Quantity in stock',
                            hint: 'e.g. 24',
                            controller: _quantityController,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 11 * s),
                    _AvailabilityCard(
                      s: s,
                      value: _available,
                      onChanged: (v) => setState(() => _available = v),
                    ),
                    // Pushes the buttons to the bottom on taller screens,
                    // while never going below the reference gap.
                    SizedBox(height: 14 * s),
                    const Spacer(),
                    _ActionButton(
                      s: s,
                      label: 'Save Item',
                      height: 36,
                      radius: 14,
                      fill: _Palette.green,
                      textColor: _Palette.white,
                      fontSize: 10.5,
                      onPressed: _onSave,
                    ),
                    SizedBox(height: 9 * s),
                    _ActionButton(
                      s: s,
                      label: 'Cancel',
                      height: 31,
                      radius: 14,
                      fill: _Palette.cancelFill,
                      textColor: _Palette.ink,
                      fontSize: 10,
                      onPressed: () => 
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AdminMenuPage(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// Title – script font. Add Pacifico (see pubspec) – falls back to the
/// default font if the asset is missing.
/// ---------------------------------------------------------------------------
class _Title extends StatelessWidget {
  const _Title({required this.s});
  final double s;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36 * s,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Add Item',
          style: TextStyle(
            fontFamily: 'Pacifico',
            fontSize: 26 * s,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
            color: _Palette.red,
            height: 1.1,
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// Dashed "Add photo" box. No asset needed: it only shows an icon + label.
/// Replace the child with `Image.asset(...)` / `Image.file(...)` once a photo
/// has been picked.
/// ---------------------------------------------------------------------------
class _AddPhotoBox extends StatelessWidget {
  const _AddPhotoBox({required this.s, required this.onTap});
  final double s;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = 16 * s;
    return SizedBox(
      height: 78 * s,
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: _Palette.red,
          strokeWidth: 1.2 * s,
          radius: radius,
          dash: 5 * s,
          gap: 4 * s,
        ),
        child: Material(
          color: _Palette.photoFill,
          borderRadius: BorderRadius.circular(radius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.photo_camera_outlined,
                    size: 17 * s, color: _Palette.red),
                SizedBox(height: 6 * s),
                Text(
                  'Add photo',
                  style: TextStyle(
                    fontSize: 9.5 * s,
                    fontWeight: FontWeight.w700,
                    color: _Palette.red,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.radius,
    required this.dash,
    required this.gap,
  });

  final Color color;
  final double strokeWidth;
  final double radius;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    ).deflate(strokeWidth / 2);

    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final end = math.min(distance + dash, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) =>
      old.color != color ||
      old.strokeWidth != strokeWidth ||
      old.radius != radius ||
      old.dash != dash ||
      old.gap != gap;
}

/// ---------------------------------------------------------------------------
/// Labels and text fields
/// ---------------------------------------------------------------------------
class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text, {required this.s});
  final String text;
  final double s;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 12 * s,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 8.5 * s,
            fontWeight: FontWeight.w700,
            color: _Palette.ink,
          ),
        ),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.s,
    required this.label,
    required this.hint,
    required this.controller,
  });

  final double s;
  final String label;
  final String hint;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FieldLabel(label, s: s),
        SizedBox(height: 2 * s),
        _RoundedTextField(
          s: s,
          height: 30,
          controller: controller,
          hint: hint,
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}

class _RoundedTextField extends StatelessWidget {
  const _RoundedTextField({
    required this.s,
    required this.height,
    required this.controller,
    required this.hint,
    this.keyboardType,
  });

  final double s;
  final double height;
  final TextEditingController controller;
  final String hint;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(10 * s),
          borderSide: BorderSide(color: color, width: 1),
        );

    return SizedBox(
      height: height * s,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        expands: true,
        minLines: null,
        maxLines: null,
        textAlignVertical: TextAlignVertical.center,
        cursorColor: _Palette.red,
        style: TextStyle(fontSize: 9 * s, color: _Palette.ink),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(fontSize: 9 * s, color: _Palette.hint),
          filled: true,
          fillColor: _Palette.white,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 11 * s),
          border: border(_Palette.fieldBorder),
          enabledBorder: border(_Palette.fieldBorder),
          focusedBorder: border(_Palette.red),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// Category chips (single select, wraps to a second row like the reference)
/// ---------------------------------------------------------------------------
class _CategoryChips extends StatelessWidget {
  const _CategoryChips({
    required this.s,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  final double s;
  final List<String> categories;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6 * s,
      runSpacing: 5 * s,
      children: [
        for (final c in categories)
          _CategoryChip(
            s: s,
            label: c,
            isSelected: c == selected,
            onTap: () => onSelected(c),
          ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.s,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final double s;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20 * s),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 4 * s,
            offset: Offset(0, 1 * s),
          ),
        ],
      ),
      child: Material(
        color: isSelected ? _Palette.red : _Palette.white,
        borderRadius: BorderRadius.circular(20 * s),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 22 * s,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 11 * s),
              child: Center(
                widthFactor: 1,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 8.5 * s,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? _Palette.white : _Palette.ink,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// "Available to customers" card with switch
/// ---------------------------------------------------------------------------
class _AvailabilityCard extends StatelessWidget {
  const _AvailabilityCard({
    required this.s,
    required this.value,
    required this.onChanged,
  });

  final double s;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45 * s,
      padding: EdgeInsets.symmetric(horizontal: 11 * s),
      decoration: BoxDecoration(
        color: _Palette.white,
        borderRadius: BorderRadius.circular(12 * s),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 6 * s,
            offset: Offset(0, 1 * s),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Available to customers',
                  style: TextStyle(
                    fontSize: 10 * s,
                    fontWeight: FontWeight.w800,
                    color: _Palette.ink,
                  ),
                ),
                SizedBox(height: 2 * s),
                Text(
                  'Turn off to keep it hidden for now',
                  style: TextStyle(
                    fontSize: 7.5 * s,
                    color: _Palette.subtle,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 36 * s,
            height: 22 * s,
            child: FittedBox(
              child: Switch(
                value: value,
                onChanged: onChanged,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                thumbColor: WidgetStateProperty.all(_Palette.white),
                trackColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.selected)
                      ? _Palette.green
                      : const Color(0xFFD8CCC2),
                ),
                trackOutlineColor:
                    WidgetStateProperty.all(Colors.transparent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// Full-width action buttons (Save Item / Cancel)
/// ---------------------------------------------------------------------------
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.s,
    required this.label,
    required this.height,
    required this.radius,
    required this.fill,
    required this.textColor,
    required this.fontSize,
    required this.onPressed,
  });

  final double s;
  final String label;
  final double height;
  final double radius;
  final Color fill;
  final Color textColor;
  final double fontSize;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height * s,
      child: Material(
        color: fill,
        borderRadius: BorderRadius.circular(radius * s),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: fontSize * s,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}