class Formatters {
  const Formatters._();

  /// Formats large integers compactly (e.g. 1250 -> 1.25K, 3600000 -> 3.6M).
  static String compact(num value) {
    final abs = value.abs();
    if (abs >= 1000000000) {
      return '${_trim(value / 1000000000)}B';
    }
    if (abs >= 1000000) {
      return '${_trim(value / 1000000)}M';
    }
    if (abs >= 1000) {
      return '${_trim(value / 1000)}K';
    }
    return value.round().toString();
  }

  static String exactInt(num value) {
    final str = value.round().toString();
    final isNeg = str.startsWith('-');
    final digits = isNeg ? str.substring(1) : str;
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final posFromEnd = digits.length - i;
      buffer.write(digits[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write(',');
      }
    }
    return isNeg ? '-${buffer.toString()}' : buffer.toString();
  }

  static String duration(Duration duration, {required bool isArabic}) {
    var totalSeconds = duration.inSeconds;
    if (totalSeconds <= 0) {
      return isArabic ? '0ث' : '0s';
    }
    final days = totalSeconds ~/ 86400;
    totalSeconds %= 86400;
    final hours = totalSeconds ~/ 3600;
    totalSeconds %= 3600;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;

    final dUnit = isArabic ? 'ي' : 'd';
    final hUnit = isArabic ? 'س' : 'h';
    final mUnit = isArabic ? 'د' : 'm';
    final sUnit = isArabic ? 'ث' : 's';

    final parts = <String>[];
    if (days > 0) parts.add('$days$dUnit');
    if (hours > 0) parts.add('$hours$hUnit');
    if (minutes > 0 && parts.length < 3) parts.add('$minutes$mUnit');
    if (seconds > 0 && days == 0 && parts.length < 3) {
      parts.add('$seconds$sUnit');
    }
    return parts.join(' ');
  }

  static String _trim(double value) {
    final fixed = value >= 100 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
    if (!fixed.contains('.')) {
      return fixed;
    }
    return fixed
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }
}
