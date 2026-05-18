import 'package:flutter/material.dart';
import 'screens/portal_selection_screen.dart';

void main() {
  runApp(AiGineersApp());
}

class AiGineersApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Service Orchestrator',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
      home: PortalSelectionScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
