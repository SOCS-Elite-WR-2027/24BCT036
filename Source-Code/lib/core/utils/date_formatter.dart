String formatDate(DateTime value) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${value.day} ${months[value.month - 1]} ${value.year}';
}

String formatDateTime(DateTime value) {
  final hour = value.hour % 12 == 0 ? 12 : value.hour % 12;
  final period = value.hour >= 12 ? 'PM' : 'AM';
  final minute = value.minute.toString().padLeft(2, '0');
  return '${formatDate(value)}, $hour:$minute $period';
}

String formatRelativeDay(DateTime value, {DateTime? now}) {
  final reference = now ?? DateTime.now();
  final start = DateTime(value.year, value.month, value.day);
  final refStart = DateTime(reference.year, reference.month, reference.day);
  final days = refStart.difference(start).inDays;
  if (days == 0) return 'Today';
  if (days == 1) return 'Yesterday';
  if (days > 1 && days < 7) return '$days days ago';
  return formatDate(value);
}
