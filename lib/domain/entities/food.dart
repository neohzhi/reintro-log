enum FoodStatus { untested, successful, needsReview }

class Food {
  final String id;
  final String name;
  final String categoryId;
  final FoodStatus status;

  const Food({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.status,
  });

  Food copyWith({String? name, String? categoryId, FoodStatus? status}) => Food(
        id: id,
        name: name ?? this.name,
        categoryId: categoryId ?? this.categoryId,
        status: status ?? this.status,
      );
}
