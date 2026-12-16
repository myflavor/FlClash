import 'package:fl_clash/common/common.dart';
import 'package:fl_clash/enum/enum.dart';
import 'package:flutter/material.dart';

class CoreStatusPill extends StatelessWidget {
  final CoreStatus coreStatus;
  final VoidCallback? onPressed;

  const CoreStatusPill({
    super.key,
    required this.coreStatus,
    required this.onPressed,
  });

  ({Color background, Color border, Color foreground, Color dot}) _colors(
    BuildContext context,
  ) {
    final isDark = Theme.brightnessOf(context) == Brightness.dark;
    return switch (coreStatus) {
      CoreStatus.connected when isDark => (
        background: const Color(0xFF1E3A2B),
        border: const Color(0xFF2F5D43),
        foreground: const Color(0xFF8CE0A8),
        dot: const Color(0xFF4CD07D),
      ),
      CoreStatus.connected => (
        background: const Color(0xFFE6F4EA),
        border: const Color(0xFFCBE8D4),
        foreground: const Color(0xFF137333),
        dot: const Color(0xFF1E8E3E),
      ),
      CoreStatus.disconnected when isDark => (
        background: const Color(0xFF3B1E1F),
        border: const Color(0xFF5F2B2C),
        foreground: const Color(0xFFF28B82),
        dot: const Color(0xFFF26B63),
      ),
      CoreStatus.disconnected => (
        background: const Color(0xFFFCE8E6),
        border: const Color(0xFFF6C6C1),
        foreground: const Color(0xFFB3261E),
        dot: const Color(0xFFD93025),
      ),
      CoreStatus.connecting => (
        background: context.colorScheme.surfaceContainerHigh,
        border: context.colorScheme.outlineVariant,
        foreground: context.colorScheme.onSurfaceVariant,
        dot: context.colorScheme.onSurfaceVariant,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = _colors(context);
    final label = switch (coreStatus) {
      CoreStatus.connecting => appLocalizations.starting,
      CoreStatus.connected => appLocalizations.running,
      CoreStatus.disconnected => appLocalizations.stopped,
    };
    final effectiveOnPressed = coreStatus == CoreStatus.connecting
        ? null
        : onPressed;
    return TextButton(
      onPressed: effectiveOnPressed,
      style: TextButton.styleFrom(
        backgroundColor: colors.background,
        foregroundColor: colors.foreground,
        disabledBackgroundColor: colors.background,
        disabledForegroundColor: colors.foreground,
        side: BorderSide(color: colors.border, width: 1),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
        minimumSize: const Size(0, 32),
        visualDensity: VisualDensity.standard,
        textStyle: context.textTheme.labelMedium?.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (coreStatus == CoreStatus.connecting)
            SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(
                strokeWidth: 1.6,
                color: colors.foreground,
              ),
            )
          else
            _StatusDot(
              color: colors.dot,
              hasHalo: coreStatus == CoreStatus.connected,
            ),
          const SizedBox(width: 8),
          Text(label, maxLines: 1, softWrap: false),
        ],
      ),
    );
  }
}

class _StatusDot extends StatelessWidget {
  final Color color;
  final bool hasHalo;

  const _StatusDot({required this.color, this.hasHalo = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: hasHalo
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.18),
                  spreadRadius: 3,
                ),
              ]
            : null,
      ),
    );
  }
}
