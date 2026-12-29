import 'dart:convert';
import 'dart:io';

final samples = jsonDecode(
  File('test/fixtures/upstream_20261229/input.json').readAsStringSync(),
) as Map<String, dynamic>;
final expected = jsonDecode(
  File('test/ref/fate/upstream-20261229').readAsStringSync(),
) as Map<String, dynamic>;
