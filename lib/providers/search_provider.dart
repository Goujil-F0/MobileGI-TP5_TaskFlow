import 'package:flutter_riverpod/flutter_riverpod.dart';

// Simple state for search text
final searchProvider = StateProvider<String>((ref) => "");