String? formatarData(DateTime? data) {
  if (data == null) return null;
  return "${data.day.toString().padLeft(2, '0')}/"
      "${data.month.toString().padLeft(2, '0')}/"
      "${data.year.toString().padLeft(4, '0')}";
}
