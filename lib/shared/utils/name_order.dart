import 'package:collection/collection.dart';

const _folded = {
  'ä': 'a',
  'à': 'a',
  'á': 'a',
  'â': 'a',
  'ç': 'c',
  'è': 'e',
  'é': 'e',
  'ê': 'e',
  'ë': 'e',
  'ì': 'i',
  'í': 'i',
  'î': 'i',
  'ï': 'i',
  'ñ': 'n',
  'ö': 'o',
  'ò': 'o',
  'ó': 'o',
  'ô': 'o',
  'ü': 'u',
  'ù': 'u',
  'ú': 'u',
  'û': 'u',
  'ß': 'ss',
};

String _fold(String name) =>
    name.trim().toLowerCase().split('').map((c) => _folded[c] ?? c).join();

/// Orders names the way people look them up: ignoring case, with "Ö" next to
/// "O" and "Voliere 2" before "Voliere 10".
int compareNames(String a, String b) => compareNatural(_fold(a), _fold(b));

/// Whether [a] and [b] are the same name apart from case and spaces.
bool isSameName(String a, String b) => _plain(a) == _plain(b);

String _plain(String name) =>
    name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
