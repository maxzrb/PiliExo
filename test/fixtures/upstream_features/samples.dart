import 'dart:convert';
import 'dart:io';

final samples = jsonDecode(
  File('test/fixtures/upstream_features/input.json').readAsStringSync(),
) as Map<String, dynamic>;
final expected = jsonDecode(
  File('test/ref/fate/upstream-features').readAsStringSync(),
) as Map<String, dynamic>;
