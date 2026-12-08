import 'package:flutter/material.dart';
import '../models/kuliner.dart';
import '../screens/detail_screen.dart';

void goDetail(BuildContext context, Kuliner item) {
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => DetailScreen(item: item)),
  );
}
