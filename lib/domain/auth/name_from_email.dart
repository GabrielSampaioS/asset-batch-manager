String nameFromEmail(String email) {
  final username = email.split('@').first;

  final normalized = username.replaceAll('_', '.').replaceAll('-', '.');

  final parts = normalized.split('.').where((p) => p.isNotEmpty).toList();

  if (parts.isEmpty) {
    throw ArgumentError('Invalid email format');
  }

  String capitalize(String s) =>
      s[0].toUpperCase() + s.substring(1).toLowerCase();

  return parts.map(capitalize).join(' ');
}

String companyDomainFromEmail(String email) {
  if (!email.contains('@')) {
    throw ArgumentError('Invalid email format');
  }

  final domain = email.split('@').last.toLowerCase();
  final parts = domain.split('.');

  if (parts.isEmpty || parts.first.isEmpty) {
    throw ArgumentError('Invalid email domain');
  }

  return parts.first;
}
