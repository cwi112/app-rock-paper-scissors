extension ThousandsFormat on int {
  /// 12000 → "12,000"
  String get withComma {
    final digits = abs().toString();
    final buffer = StringBuffer(this < 0 ? '-' : '');
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}
