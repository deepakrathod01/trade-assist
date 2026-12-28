import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_theme.dart';
import '../../models/market/market_models.dart';

/// Lightweight, memory-conscious dark matte candlestick + volume chart.
class CandlestickChartWidget extends StatefulWidget {
  const CandlestickChartWidget({
    super.key,
    required this.candles,
    this.emaOverlay,
    this.onSelectedCandleChanged,
  });

  final List<CandleModel> candles;
  final List<double?>? emaOverlay;
  final ValueChanged<CandleModel?>? onSelectedCandleChanged;

  @override
  State<CandlestickChartWidget> createState() => _CandlestickChartWidgetState();
}

class _CandlestickChartWidgetState extends State<CandlestickChartWidget> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    if (widget.candles.isEmpty) {
      return const SizedBox.shrink();
    }

    // Show up to the latest 100 candles for crisp mobile legibility
    final total = widget.candles.length;
    final startIdx = math.max(0, total - 100);
    final visible = widget.candles.sublist(startIdx);
    final visibleEma = widget.emaOverlay != null && widget.emaOverlay!.length == total
        ? widget.emaOverlay!.sublist(startIdx)
        : null;

    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onTapDown: (d) => _updateSelection(d.localPosition.dx, constraints.maxWidth, visible),
          onHorizontalDragUpdate: (d) =>
              _updateSelection(d.localPosition.dx, constraints.maxWidth, visible),
          child: CustomPaint(
            size: Size(constraints.maxWidth, constraints.maxHeight),
            painter: _CandlestickPainter(
              candles: visible,
              ema: visibleEma,
              selectedIndex: _selectedIndex,
            ),
          ),
        );
      },
    );
  }

  void _updateSelection(double dx, double width, List<CandleModel> visible) {
    if (visible.isEmpty || width <= 0) return;
    final step = width / visible.length;
    final idx = (dx / step).floor().clamp(0, visible.length - 1);
    if (_selectedIndex != idx) {
      setState(() => _selectedIndex = idx);
      widget.onSelectedCandleChanged?.call(visible[idx]);
    }
  }
}

class _CandlestickPainter extends CustomPainter {
  _CandlestickPainter({
    required this.candles,
    this.ema,
    this.selectedIndex,
  });

  final List<CandleModel> candles;
  final List<double?>? ema;
  final int? selectedIndex;

  @override
  void paint(Canvas canvas, Size size) {
    if (candles.isEmpty) return;

    final priceHeight = size.height * 0.78;
    final volTop = size.height * 0.82;
    final volHeight = size.height * 0.16;

    var minPrice = candles.first.low;
    var maxPrice = candles.first.high;
    var maxVol = 0.0;

    for (final c in candles) {
      if (c.low < minPrice) minPrice = c.low;
      if (c.high > maxPrice) maxPrice = c.high;
      if (c.volume > maxVol) maxVol = c.volume;
    }

    final priceRange = (maxPrice - minPrice).abs();
    final paddedRange = priceRange > 0 ? priceRange * 1.08 : 1.0;
    final effectiveMin = minPrice - (paddedRange - priceRange) * 0.5;

    double yForPrice(double p) {
      final norm = (p - effectiveMin) / paddedRange;
      return priceHeight - (norm * priceHeight);
    }

    // Subtle horizontal gridlines
    final gridPaint = Paint()
      ..color = AppColors.borderSubtle
      ..strokeWidth = 1;
    for (var i = 1; i <= 3; i++) {
      final y = priceHeight * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final step = size.width / candles.length;
    final bodyWidth = math.max(2.0, step * 0.62);

    final bullPaint = Paint()..color = AppColors.bullish;
    final bearPaint = Paint()..color = AppColors.bearish;
    final bullVolPaint = Paint()..color = AppColors.bullish.withValues(alpha: 0.35);
    final bearVolPaint = Paint()..color = AppColors.bearish.withValues(alpha: 0.35);

    for (var i = 0; i < candles.length; i++) {
      final c = candles[i];
      final cx = i * step + step * 0.5;
      final paint = c.isBullish ? bullPaint : bearPaint;

      // Wick
      canvas.drawLine(
        Offset(cx, yForPrice(c.high)),
        Offset(cx, yForPrice(c.low)),
        paint..strokeWidth = 1.2,
      );

      // Body
      final topY = yForPrice(math.max(c.open, c.close));
      final botY = yForPrice(math.min(c.open, c.close));
      final rectHeight = math.max(1.5, botY - topY);
      canvas.drawRect(
        Rect.fromLTWH(cx - bodyWidth * 0.5, topY, bodyWidth, rectHeight),
        paint,
      );

      // Volume bar
      if (maxVol > 0) {
        final vh = (c.volume / maxVol) * volHeight;
        canvas.drawRect(
          Rect.fromLTWH(
            cx - bodyWidth * 0.5,
            volTop + (volHeight - vh),
            bodyWidth,
            vh,
          ),
          c.isBullish ? bullVolPaint : bearVolPaint,
        );
      }
    }

    // EMA overlay
    if (ema != null) {
      final emaPaint = Paint()
        ..color = AppColors.accent
        ..strokeWidth = 1.4
        ..style = PaintingStyle.stroke;
      final path = Path();
      var started = false;
      for (var i = 0; i < candles.length; i++) {
        final val = ema![i];
        if (val == null) continue;
        final cx = i * step + step * 0.5;
        final cy = yForPrice(val);
        if (!started) {
          path.moveTo(cx, cy);
          started = true;
        } else {
          path.lineTo(cx, cy);
        }
      }
      if (started) canvas.drawPath(path, emaPaint);
    }

    // Crosshair
    if (selectedIndex != null && selectedIndex! < candles.length) {
      final cx = selectedIndex! * step + step * 0.5;
      final crossPaint = Paint()
        ..color = AppColors.textMuted
        ..strokeWidth = 1;
      canvas.drawLine(Offset(cx, 0), Offset(cx, size.height), crossPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CandlestickPainter oldDelegate) {
    return oldDelegate.candles != candles ||
        oldDelegate.ema != ema ||
        oldDelegate.selectedIndex != selectedIndex;
  }
}
