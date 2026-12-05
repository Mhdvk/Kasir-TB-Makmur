import 'package:flutter/material.dart';
import '../colors/app_colors.dart';
import '../spacing/app_spacing.dart';
import '../typography/app_font.dart';

/// Search bar reusable dengan ikon pencarian aksen & tombol clear otomatis.
class PosSearchBar extends StatefulWidget {
  const PosSearchBar({
    super.key,
    this.controller,
    required this.hintText,
    required this.onChanged,
    this.onCleared,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String> onChanged;
  final VoidCallback? onCleared;

  @override
  State<PosSearchBar> createState() => _PosSearchBarState();
}

class _PosSearchBarState extends State<PosSearchBar> {
  late final TextEditingController _internalController;
  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    _internalController = TextEditingController();
    _effectiveController.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(covariant PosSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _internalController)
          .removeListener(_onTextChanged);
      _effectiveController.addListener(_onTextChanged);
    }
  }

  void _onTextChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onTextChanged);
    _internalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasText = _effectiveController.text.isNotEmpty;

    return SearchBar(
      controller: _effectiveController,
      hintText: widget.hintText,
      hintStyle: WidgetStatePropertyAll(
        AppFont.body.copyWith(color: AppColors.textMuted),
      ),
      textStyle: const WidgetStatePropertyAll(AppFont.body),
      leading: const Icon(Icons.search, color: AppColors.accent, size: 22),
      trailing: hasText
          ? [
              IconButton(
                icon: const Icon(
                  Icons.clear,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
                tooltip: 'Bersihkan pencarian',
                onPressed: () {
                  _effectiveController.clear();
                  widget.onChanged('');
                  widget.onCleared?.call();
                },
              ),
            ]
          : null,
      elevation: const WidgetStatePropertyAll(0.0),
      backgroundColor: const WidgetStatePropertyAll(AppColors.surface),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: AppRadius.brMd,
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      onChanged: widget.onChanged,
    );
  }
}

/// Wrapper PreferredSize siap pakai untuk `AppBar(bottom: PosSearchAppBarBottom(...))`.
class PosSearchAppBarBottom extends StatelessWidget
    implements PreferredSizeWidget {
  const PosSearchAppBarBottom({
    super.key,
    this.controller,
    required this.hintText,
    required this.onChanged,
    this.onCleared,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String> onChanged;
  final VoidCallback? onCleared;

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: PosSearchBar(
        controller: controller,
        hintText: hintText,
        onChanged: onChanged,
        onCleared: onCleared,
      ),
    );
  }
}
