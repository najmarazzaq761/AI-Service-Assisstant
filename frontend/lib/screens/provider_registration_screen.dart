import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'login_screen.dart';

class ProviderRegistrationScreen extends StatefulWidget {
  @override
  _ProviderRegistrationScreenState createState() => _ProviderRegistrationScreenState();
}

class _ProviderRegistrationScreenState extends State<ProviderRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _professionController = TextEditingController();
  final _experienceController = TextEditingController();
  final _addressController = TextEditingController();
  final _emailController = TextEditingController();
  final _contactController = TextEditingController();
  final _availabilityController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  final ApiService _apiService = ApiService();

  void _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        bool success = await _apiService.registerProvider({
          'name': _nameController.text,
          'profession': _professionController.text,
          'work_experience': _experienceController.text,
          'address': _addressController.text,
          'email': _emailController.text,
          'contact_number': _contactController.text,
          'availability_hours': _availabilityController.text,
          'password': _passwordController.text,
        });
        
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Provider Registered Successfully! Please login.')));
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen(role: 'provider')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registration Failed')));
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
      setState(() => _isLoading = false);
    }
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.orangeAccent),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
        validator: (v) => v!.isEmpty ? 'Required' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Provider Registration'),
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.2],
          ),
        ),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(Icons.engineering, size: 60, color: Colors.orangeAccent),
                    SizedBox(height: 10),
                    Text('Join as a Professional', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 30),
                    _buildTextField(_nameController, 'Full Name', Icons.badge),
                    _buildTextField(_professionController, 'Profession (e.g. Plumber)', Icons.work),
                    _buildTextField(_experienceController, 'Work Experience', Icons.timeline),
                    _buildTextField(_addressController, 'Service Area', Icons.map),
                    _buildTextField(_emailController, 'Email Address', Icons.email),
                    _buildTextField(_contactController, 'Contact Number', Icons.phone),
                    _buildTextField(_availabilityController, 'Availability Hours', Icons.access_time),
                    _buildTextField(_passwordController, 'Password', Icons.lock, isPassword: true),
                    SizedBox(height: 20),
                    _isLoading 
                        ? Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: _register,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orangeAccent,
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text('REGISTER AS PROVIDER', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
