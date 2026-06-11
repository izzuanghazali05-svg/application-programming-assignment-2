class Homestay {
  final int id;
  final String name;
  final String state;
  final String district;
  final String address;
  final String description;
  final double priceMin;
  final String? imageUrl;
  final String? contactName;
  final List<String> activities;
  final List<String> amenities;

  Homestay({
    required this.id,
    required this.name,
    required this.state,
    required this.district,
    required this.address,
    required this.description,
    required this.priceMin,
    this.imageUrl,
    this.contactName,
    required this.activities,
    required this.amenities,
  });

  factory Homestay.fromJson(Map<String, dynamic> json) {
    return Homestay(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      state: json['state'] ?? '',
      district: json['district'] ?? '',
      address: json['address'] ?? '',
      description: json['description'] ?? 'No description available.',
      priceMin: (json['price_min'] ?? 0).toDouble(),
      imageUrl: json['image_url'],
      contactName: json['contact_name'],
      activities: List<String>.from(json['activities'] ?? []),
      amenities: List<String>.from(json['amenities'] ?? []),
    );
  }
}
