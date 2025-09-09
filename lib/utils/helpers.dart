import 'package:flutter/material.dart';

int randomPastelInt() {
  final seed = DateTime.now().millisecondsSinceEpoch;
  final r = (seed % 128) + 100;
  final g = ((seed ~/ 7) % 128) + 100;
  final b = ((seed ~/ 13) % 128) + 100;
  return (0xFF << 24) | (r << 16) | (g << 8) | b;
}

String fmt(DateTime? dt) {
  if (dt == null) return 'now';
  final local = dt.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm';
}
