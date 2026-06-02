class Category {
  final String categoryname;
  final String emoji;
  final bool isSelected;
  Category({
    required this.categoryname,
    required this.emoji,
    this.isSelected = false,
  });

  @override
  bool operator ==(Object other) =>
      other is Category && other.categoryname == categoryname;

  @override
  int get hashCode => categoryname.hashCode;
}
