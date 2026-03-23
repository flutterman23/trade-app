import 'package:intl/intl.dart';

class Formatters {
  static final NumberFormat _priceFormat = NumberFormat('#,##,##0.00', 'en_IN');
  static final NumberFormat _volumeFormat = NumberFormat.compact(locale: 'en_IN');
  static final NumberFormat _percentFormat =
      NumberFormat('+#,##0.00;-#,##0.00', 'en_US');
  static final NumberFormat _changeFormat =
      NumberFormat('+#,##0.00;-#,##0.00', 'en_IN');

  static String formatPrice(double price) => '₹${_priceFormat.format(price)}';

  static String formatChange(double change) => _changeFormat.format(change);

  static String formatPercent(double percent) =>
      '${_percentFormat.format(percent)}%';

  static String formatVolume(double volume) => _volumeFormat.format(volume);
}
