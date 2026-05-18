import 'package:flutter_riverpod/flutter_riverpod.dart';

// Simple state for the active filter
final filterProvider = StateProvider<String>((ref) => "All");