import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/hotel_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/hotel_model.dart';
import '../../utils/validators.dart';
import '../../widgets/custom_text_field.dart';

class AddHotelScreen extends StatefulWidget {
  const AddHotelScreen({super.key});

  @override
  State<AddHotelScreen> createState() => _AddHotelScreenState();
}

class _AddHotelScreenState extends State<AddHotelScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _countryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _roomsController = TextEditingController();
  final _priceController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  double _rating = 3.0;
  final List<String> _selectedAmenities = [];

  final List<String> _availableAmenities = [
    'WiFi',
    'Parking',
    'Pool',
    'Gym',
    'Restaurant',
    'Room Service',
    'Spa',
    'Bar',
    'Conference Room',
    'Airport Shuttle',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _countryController.dispose();
    _descriptionController.dispose();
    _roomsController.dispose();
    _priceController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleAddHotel() async {
    if (_formKey.currentState!.validate()) {
      final hotelProvider = Provider.of<HotelProvider>(context, listen: false);
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      final hotel = Hotel(
        id: '',
        name: _nameController.text.trim(),
        address: _addressController.text.trim(),
        city: _cityController.text.trim(),
        country: _countryController.text.trim(),
        description: _descriptionController.text.trim(),
        numberOfRooms: int.parse(_roomsController.text),
        pricePerNight: double.parse(_priceController.text),
        rating: _rating,
        amenities: _selectedAmenities,
        phoneNumber: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        createdAt: DateTime.now(),
        createdBy: authProvider.user?.uid ?? '',
      );

      final success = await hotelProvider.addHotel(hotel);

      if (!mounted) return;

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Hotel added successfully!'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context);
      } else if (hotelProvider.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(hotelProvider.errorMessage!),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hotelProvider = Provider.of<HotelProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Hotel'),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            CustomTextField(
              controller: _nameController,
              label: 'Hotel Name',
              hint: 'Enter hotel name',
              prefixIcon: Icons.hotel,
              validator: Validators.validateRequired,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _addressController,
              label: 'Address',
              hint: 'Enter street address',
              prefixIcon: Icons.location_on_outlined,
              validator: Validators.validateRequired,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _cityController,
                    label: 'City',
                    hint: 'Enter city',
                    prefixIcon: Icons.location_city,
                    validator: Validators.validateRequired,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomTextField(
                    controller: _countryController,
                    label: 'Country',
                    hint: 'Enter country',
                    prefixIcon: Icons.flag,
                    validator: Validators.validateRequired,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _descriptionController,
              label: 'Description',
              hint: 'Enter hotel description',
              prefixIcon: Icons.description_outlined,
              maxLines: 4,
              validator: Validators.validateRequired,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _roomsController,
                    label: 'Number of Rooms',
                    hint: 'Enter number',
                    prefixIcon: Icons.bed,
                    keyboardType: TextInputType.number,
                    validator: Validators.validateNumber,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomTextField(
                    controller: _priceController,
                    label: 'Price per Night',
                    hint: 'Enter price',
                    prefixIcon: Icons.attach_money,
                    keyboardType: TextInputType.number,
                    validator: Validators.validatePrice,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _phoneController,
              label: 'Phone Number',
              hint: 'Enter phone number',
              prefixIcon: Icons.phone,
              keyboardType: TextInputType.phone,
              validator: Validators.validatePhone,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _emailController,
              label: 'Email Address',
              hint: 'Enter email',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.validateEmail,
            ),
            const SizedBox(height: 24),
            Text(
              'Rating: ${_rating.toStringAsFixed(1)} stars',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Slider(
              value: _rating,
              min: 0,
              max: 5,
              divisions: 10,
              label: _rating.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  _rating = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(
              'Amenities',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _availableAmenities.map((amenity) {
                final isSelected = _selectedAmenities.contains(amenity);
                return FilterChip(
                  label: Text(amenity),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedAmenities.add(amenity);
                      } else {
                        _selectedAmenities.remove(amenity);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: hotelProvider.isLoading ? null : _handleAddHotel,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: hotelProvider.isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'Add Hotel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
