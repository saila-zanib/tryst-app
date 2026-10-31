class NameUtils {
  NameUtils._(); // no object needed, only static methods

  // "Umul Baneen" → "UB", "saila" → "S", "" → "?"
  static String initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return "?";
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}