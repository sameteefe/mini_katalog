String formatPrice(double value) {
  final whole = value.truncate().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    if (i > 0 && (whole.length - i) % 3 == 0) buffer.write(',');
    buffer.write(whole[i]);
  }
  final cents = ((value - value.truncate()) * 100).round();
  return cents == 0
      ? '\$$buffer'
      : '\$$buffer.${cents.toString().padLeft(2, '0')}';
}
