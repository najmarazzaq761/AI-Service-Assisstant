import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/service_models.dart';
import 'portal_selection_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  @override
  _AdminDashboardScreenState createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final ApiService _apiService = ApiService();
  late Future<AdminStats> _statsFuture;

  @override
  void initState() {
    super.initState();
    _statsFuture = _apiService.getAdminStats();
  }

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => PortalSelectionScreen()),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, List<Color> gradientColors) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors[1].withOpacity(0.5),
            blurRadius: 10,
            offset: Offset(0, 5),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            SizedBox(height: 15),
            Text(title, style: TextStyle(fontSize: 16, color: Colors.white70, fontWeight: FontWeight.w500)),
            SizedBox(height: 5),
            Text(value, style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Admin Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo.shade900,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () => setState(() => _statsFuture = _apiService.getAdminStats()),
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: _logout,
          )
        ],
      ),
      body: FutureBuilder<AdminStats>(
        future: _statsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return Center(child: Text('No stats available'));
          }

          final stats = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Platform Overview', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo.shade900)),
                SizedBox(height: 20),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    children: [
                      _buildStatCard('Active Users', stats.activeUsers.toString(), Icons.people, [Colors.blue.shade400, Colors.blue.shade800]),
                      _buildStatCard('Providers', stats.activeProviders.toString(), Icons.engineering, [Colors.orange.shade400, Colors.orange.shade800]),
                      _buildStatCard('Bookings', stats.activeBookings.toString(), Icons.book_online, [Colors.green.shade400, Colors.green.shade800]),
                      _buildStatCard('Visitors', stats.visitors.toString(), Icons.visibility, [Colors.purple.shade400, Colors.purple.shade800]),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
