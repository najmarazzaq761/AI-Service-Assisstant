import 'package:flutter/material.dart';
import 'user_registration_screen.dart';
import 'provider_registration_screen.dart';
import 'login_screen.dart';
import 'home_screen.dart'; // The existing AI Orchestrator screen

class PortalSelectionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo.shade900, Colors.deepPurple.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.auto_awesome, size: 80, color: Colors.amberAccent),
                  SizedBox(height: 20),
                  Text(
                    'AiGineers',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'AI Service Orchestrator Platform',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: Colors.white70),
                  ),
                  SizedBox(height: 50),
                  
                  _buildPortalCard(
                    context, 
                    title: 'Service User', 
                    icon: Icons.person, 
                    color: Colors.blueAccent,
                    onLogin: () => _gotoLogin(context, 'user'),
                    onRegister: () => Navigator.push(context, MaterialPageRoute(builder: (_) => UserRegistrationScreen())),
                  ),
                  SizedBox(height: 20),
                  
                  _buildPortalCard(
                    context, 
                    title: 'Service Provider', 
                    icon: Icons.engineering, 
                    color: Colors.orangeAccent,
                    onLogin: () => _gotoLogin(context, 'provider'),
                    onRegister: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProviderRegistrationScreen())),
                  ),
                  SizedBox(height: 20),
                  
                  _buildAdminCard(context),
                  
                  SizedBox(height: 40),
                  TextButton(
                    child: Text('Skip to AI Demo (No Login)', style: TextStyle(color: Colors.white54, decoration: TextDecoration.underline)),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _gotoLogin(BuildContext context, String role) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen(role: role)));
  }

  Widget _buildPortalCard(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onLogin, required VoidCallback onRegister}) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white.withOpacity(0.9),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color)),
                SizedBox(width: 15),
                Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onLogin,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: color, side: BorderSide(color: color),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text('Login'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onRegister,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color, foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text('Register'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAdminCard(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white.withOpacity(0.9),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: CircleAvatar(backgroundColor: Colors.redAccent.withOpacity(0.2), child: Icon(Icons.admin_panel_settings, color: Colors.redAccent)),
        title: Text('Admin Portal', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () => _gotoLogin(context, 'admin'),
      ),
    );
  }
}
