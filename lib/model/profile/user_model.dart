class UserModel {
  final String name;
  final String email;
  final String? imageUrl;

  const UserModel({
    required this.name,
    required this.email,
    this.imageUrl,
  });

  // Replace these sample values with the signed-in user's data.
  factory UserModel.demo() {
    return const UserModel(
      name: 'Yousef Elghazalawy',
      email: 'yousef@example.com',
      imageUrl: null,
    );
  }
}
