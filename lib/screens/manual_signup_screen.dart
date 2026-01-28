import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';
import '../models/user_model.dart';
import 'user_details_screen.dart';

class ManualSignupScreen extends StatefulWidget {
  const ManualSignupScreen({super.key});

  @override
  State<ManualSignupScreen> createState() => _ManualSignupScreenState();
}

class _ManualSignupScreenState extends State<ManualSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _instagramController = TextEditingController();
  final _youtubeController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedGender;
  bool _isFormValid = false;

  final List<String> _genders = ['Male', 'Female', 'Other', 'Prefer not to say'];

  void _validateForm() {
    setState(() {
      _isFormValid = _formKey.currentState?.validate() ?? false;
      if (_selectedDate == null || _selectedGender == null) {
        _isFormValid = false;
      }
      // Check 13+ age
      if (_selectedDate != null) {
        final age = DateTime.now().year - _selectedDate!.year;
        if (age < 13) _isFormValid = false;
      }
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 13)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _validateForm();
    }
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate() && _selectedDate != null && _selectedGender != null) {
      final user = UserModel(
        signupType: SignupType.manual,
        fullName: _fullNameController.text,
        username: _usernameController.text,
        dateOfBirth: _selectedDate,
        gender: _selectedGender,
        instagramUsername: _instagramController.text,
        youtubeChannelUsername: _youtubeController.text,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => UserDetailsScreen(user: user),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manual Signup')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          onChanged: _validateForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _fullNameController,
                decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Full Name is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: 'Username', border: OutlineInputBorder()),
                validator: (value) => (value == null || value.length < 3) ? 'Username must be at least 3 characters' : null,
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: () => _selectDate(context),
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Date of Birth', border: OutlineInputBorder()),
                  child: Text(
                    _selectedDate == null ? 'Select Date' : _selectedDate!.toLocal().toString().split(' ')[0],
                    style: TextStyle(color: _selectedDate == null ? Colors.grey : Colors.black),
                  ),
                ),
              ),
              if (_selectedDate != null && (DateTime.now().year - _selectedDate!.year < 13))
                const Padding(
                  padding: EdgeInsets.only(top: 8.0, left: 12),
                  child: Text('User must be 13+', style: TextStyle(color: Colors.red, fontSize: 12)),
                ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedGender,
                decoration: const InputDecoration(labelText: 'Gender', border: OutlineInputBorder()),
                items: _genders.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                onChanged: (value) {
                  setState(() => _selectedGender = value);
                  _validateForm();
                },
                validator: (value) => value == null ? 'Gender is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _instagramController,
                decoration: const InputDecoration(labelText: 'Instagram Username', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Instagram username is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _youtubeController,
                decoration: const InputDecoration(labelText: 'YouTube Channel Name', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'YouTube channel name is required' : null,
              ),
              const SizedBox(height: 40),
              SlideAction(
                onSubmit: _isFormValid ? () => _submitForm() : null,
                text: 'Swipe to Sign Up',
                enabled: _isFormValid,
                innerColor: const Color(0xFF4A90E2),
                outerColor: Colors.white,
                sliderButtonIcon: const Icon(Icons.arrow_forward, color: Colors.white),
                submittedIcon: const Icon(Icons.check, color: Colors.white),
                key: ValueKey(_isFormValid), // Rebuild to update state if needed
              ),
              if (!_isFormValid)
                const Padding(
                  padding: EdgeInsets.only(top: 12.0),
                  child: Text(
                    'Please fill all fields correctly to enable swipe.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _instagramController.dispose();
    _youtubeController.dispose();
    super.dispose();
  }
}
