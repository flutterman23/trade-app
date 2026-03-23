import 'package:flutter/material.dart';
import '../models/stock.dart';
import '../utils/app_theme.dart';
import '../utils/formatters.dart';

class StockCard extends StatelessWidget {
  final Stock stock;
  final bool isEditMode;
  final VoidCallback? onTap;

  const StockCard({
    super.key,
    required this.stock,
    this.isEditMode = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder, width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          splashColor: AppColors.primary.withOpacity(0.06),
          highlightColor: AppColors.primary.withOpacity(0.03),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                if (isEditMode) ...[
                  _DragHandleIcon(),
                  const SizedBox(width: 10),
                ],
                _StockAvatar(symbol: stock.symbol, isPositive: stock.isPositive),
                const SizedBox(width: 12),
                Expanded(
                  child: _StockInfo(stock: stock),
                ),
                const SizedBox(width: 12),
                _PriceInfo(stock: stock),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DragHandleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.drag_indicator_rounded,
      color: AppColors.dragHandle,
      size: 20,
    );
  }
}

class _StockAvatar extends StatelessWidget {
  final String symbol;
  final bool isPositive;

  const _StockAvatar({required this.symbol, required this.isPositive});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: isPositive
            ? AppColors.positiveBackground
            : AppColors.negativeBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isPositive
              ? AppColors.positive.withOpacity(0.25)
              : AppColors.negative.withOpacity(0.25),
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          symbol.length >= 2 ? symbol.substring(0, 2) : symbol,
          style: TextStyle(
            color: isPositive ? AppColors.positive : AppColors.negative,
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class _StockInfo extends StatelessWidget {
  final Stock stock;

  const _StockInfo({required this.stock});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          stock.symbol,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          stock.companyName,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 11.5,
            fontWeight: FontWeight.w400,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            _InfoChip(
              label: 'O',
              value: Formatters.formatPrice(stock.openPrice),
            ),
            const SizedBox(width: 6),
            _InfoChip(
              label: 'H',
              value: Formatters.formatPrice(stock.highPrice),
              color: AppColors.positive,
            ),
            const SizedBox(width: 6),
            _InfoChip(
              label: 'L',
              value: Formatters.formatPrice(stock.lowPrice),
              color: AppColors.negative,
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;

  const _InfoChip({
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$label: ',
          style: TextStyle(
            color: color ?? AppColors.textMuted,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _PriceInfo extends StatelessWidget {
  final Stock stock;

  const _PriceInfo({required this.stock});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          Formatters.formatPrice(stock.currentPrice),
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 4),
        _ChangeBadge(stock: stock),
        const SizedBox(height: 4),
        Text(
          'Vol: ${Formatters.formatVolume(stock.volume)}',
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 10,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _ChangeBadge extends StatelessWidget {
  final Stock stock;

  const _ChangeBadge({required this.stock});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: stock.isPositive
            ? AppColors.positiveBackground
            : AppColors.negativeBackground,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: stock.isPositive
              ? AppColors.positive.withOpacity(0.2)
              : AppColors.negative.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            stock.isPositive
                ? Icons.arrow_drop_up_rounded
                : Icons.arrow_drop_down_rounded,
            color: stock.isPositive ? AppColors.positive : AppColors.negative,
            size: 14,
          ),
          Text(
            Formatters.formatPercent(stock.changePercent.abs()),
            style: TextStyle(
              color:
                  stock.isPositive ? AppColors.positive : AppColors.negative,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
