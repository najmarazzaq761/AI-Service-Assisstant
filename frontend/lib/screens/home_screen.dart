import 'package:flutter/material.dart';
import '../models/service_models.dart';
import '../services/api_service.dart';
import 'portal_selection_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  OrchestrationResponse? _response;

  void _submitRequest() async {
    if (_controller.text.isEmpty) return;
    FocusScope.of(context).unfocus(); // Hide keyboard
    
    setState(() {
      _isLoading = true;
      _response = null;
    });

    try {
      final response = await _apiService.orchestrateService(_controller.text, 'en');
      setState(() {
        _response = response;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => PortalSelectionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('AiGineers Copilot', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo.shade900,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: _logout,
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _response == null && !_isLoading
                ? _buildEmptyState()
                : _isLoading 
                    ? Center(child: CircularProgressIndicator(color: Colors.indigo))
                    : _buildResults(),
          ),
          _buildChatInput(),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_awesome, size: 80, color: Colors.indigo.shade200),
          SizedBox(height: 20),
          Text(
            'How can I help you today?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.indigo.shade900),
          ),
          SizedBox(height: 10),
          Text(
            'e.g. "I need an electrician in DHA Phase 5"',
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          )
        ],
      ),
    );
  }

  Widget _buildChatInput() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Describe the service you need...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
              onSubmitted: (_) => _submitRequest(),
            ),
          ),
          SizedBox(width: 10),
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.indigo.shade900,
            child: IconButton(
              icon: Icon(Icons.send, color: Colors.white),
              onPressed: _submitRequest,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildResults() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        _buildSectionTitle('AI Orchestrator Output', Icons.psychology),
        ..._response!.logs.map((log) => _buildReasoningLog(log)).toList(),
        SizedBox(height: 30),
        
        _buildSectionTitle('Selected Provider', Icons.verified),
        if (_response!.selectedProvider != null)
          _buildProviderCard(_response!.selectedProvider!),
        SizedBox(height: 30),
        
        _buildSectionTitle('Booking Status', Icons.check_circle),
        _buildFinalResponseCard(_response!.finalResponse),
      ],
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigo.shade900, size: 24),
          SizedBox(width: 10),
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.indigo.shade900)),
        ],
      ),
    );
  }

  Widget _buildReasoningLog(ReasoningLog log) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.indigo.shade100)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.smart_toy, size: 18, color: Colors.indigo),
                SizedBox(width: 8),
                Text(log.agent, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo, fontSize: 16)),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.indigo.shade50, borderRadius: BorderRadius.circular(20)),
                  child: Text(log.action, style: TextStyle(fontSize: 12, color: Colors.indigo.shade700)),
                )
              ],
            ),
            SizedBox(height: 12),
            Text(log.thought, style: TextStyle(fontSize: 15, color: Colors.grey.shade800, height: 1.4)),
          ],
        ),
      ),
    );
  }

  Widget _buildProviderCard(Provider provider) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(colors: [Colors.white, Colors.orange.shade50], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(radius: 30, backgroundColor: Colors.orange.shade100, child: Icon(Icons.person, size: 40, color: Colors.orange.shade800)),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(provider.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Text('${provider.serviceType} • ${provider.location}', style: TextStyle(color: Colors.grey.shade700)),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.white),
                      SizedBox(width: 4),
                      Text(provider.rating.toString(), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                )
              ],
            ),
            if (provider.email != null) ...[
              Divider(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(children: [Icon(Icons.phone, color: Colors.green), SizedBox(height: 4), Text(provider.contactNumber ?? 'N/A')]),
                  Column(children: [Icon(Icons.access_time, color: Colors.blue), SizedBox(height: 4), Text(provider.availabilityHours ?? 'N/A')]),
                ],
              )
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildFinalResponseCard(String response) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.green.shade50,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(Icons.mark_email_read, color: Colors.green.shade600, size: 40),
            SizedBox(width: 16),
            Expanded(
              child: Text(response, style: TextStyle(fontSize: 16, color: Colors.green.shade900, fontWeight: FontWeight.w500)),
            ),
          ],
        ),
      ),
    );
  }
}
