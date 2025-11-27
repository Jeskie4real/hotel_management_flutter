import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/hotel_model.dart';

class HotelProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<Hotel> _hotels = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Hotel> get hotels => _hotels;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchHotels() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      QuerySnapshot snapshot = await _firestore
          .collection('hotels')
          .orderBy('createdAt', descending: true)
          .get();

      _hotels = snapshot.docs.map((doc) => Hotel.fromFirestore(doc)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to fetch hotels: ${e.toString()}';
      notifyListeners();
    }
  }

  Future<bool> addHotel(Hotel hotel) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _firestore.collection('hotels').add(hotel.toFirestore());
      await fetchHotels();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to add hotel: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateHotel(Hotel hotel) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _firestore
          .collection('hotels')
          .doc(hotel.id)
          .update(hotel.toFirestore());

      await fetchHotels();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to update hotel: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteHotel(String hotelId) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _firestore.collection('hotels').doc(hotelId).delete();
      await fetchHotels();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to delete hotel: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  List<Hotel> searchHotels(String query) {
    if (query.isEmpty) return _hotels;

    return _hotels.where((hotel) {
      return hotel.name.toLowerCase().contains(query.toLowerCase()) ||
          hotel.city.toLowerCase().contains(query.toLowerCase()) ||
          hotel.country.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
