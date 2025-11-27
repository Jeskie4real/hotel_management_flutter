import 'package:cloud_firestore/cloud_firestore.dart';

class Hotel {
  final String id;
  final String name;
  final String address;
  final String city;
  final String country;
  final String description;
  final int numberOfRooms;
  final double pricePerNight;
  final double rating;
  final List<String> amenities;
  final String phoneNumber;
  final String email;
  final DateTime createdAt;
  final String createdBy;

  Hotel({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.country,
    required this.description,
    required this.numberOfRooms,
    required this.pricePerNight,
    required this.rating,
    required this.amenities,
    required this.phoneNumber,
    required this.email,
    required this.createdAt,
    required this.createdBy,
  });

  factory Hotel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Hotel(
      id: doc.id,
      name: data['name'] ?? '',
      address: data['address'] ?? '',
      city: data['city'] ?? '',
      country: data['country'] ?? '',
      description: data['description'] ?? '',
      numberOfRooms: data['numberOfRooms'] ?? 0,
      pricePerNight: (data['pricePerNight'] ?? 0).toDouble(),
      rating: (data['rating'] ?? 0).toDouble(),
      amenities: List<String>.from(data['amenities'] ?? []),
      phoneNumber: data['phoneNumber'] ?? '',
      email: data['email'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      createdBy: data['createdBy'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'address': address,
      'city': city,
      'country': country,
      'description': description,
      'numberOfRooms': numberOfRooms,
      'pricePerNight': pricePerNight,
      'rating': rating,
      'amenities': amenities,
      'phoneNumber': phoneNumber,
      'email': email,
      'createdAt': Timestamp.fromDate(createdAt),
      'createdBy': createdBy,
    };
  }
}
