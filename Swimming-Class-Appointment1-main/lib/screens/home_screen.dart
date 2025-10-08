import 'package:flutter/material.dart';
import 'basic_form_screen.dart';
import 'mixed_input_form_screen.dart';
import 'dropdown_form_screen.dart';
import 'date_time_form_screen.dart';
import 'controller_form_screen.dart';
import 'local_data_form_screen.dart';
import 'booking_screen.dart';
import '../services/auth_service.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SwimEase'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle),
            onSelected: (value) {
              if (value == 'logout') {
                final authService = AuthService();
                authService.logout();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => const AuthWrapper(),
                  ),
                );
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<String>(
                value: 'profile',
                child: Row(
                  children: [
                    const Icon(Icons.person),
                    const SizedBox(width: 8),
                    Text('Profile: ${AuthService().currentUser ?? 'User'}'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 8),
                    Text('Logout'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue, Colors.lightBlueAccent],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome to SwimEase',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Book swimming lessons with ease',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: [
                      _buildFeatureCard(
                        context,
                        'Book Lesson',
                        Icons.pool,
                        Colors.cyan,
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const BookingScreen()),
                        ),
                      ),
                      _buildFeatureCard(
                        context,
                        'Basic Form',
                        Icons.text_fields,
                        Colors.green,
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const BasicFormScreen()),
                        ),
                      ),
                      _buildFeatureCard(
                        context,
                        'Mixed Inputs',
                        Icons.check_box,
                        Colors.red,
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MixedInputFormScreen()),
                        ),
                      ),
                      _buildFeatureCard(
                        context,
                        'Dropdown Form',
                        Icons.arrow_drop_down,
                        Colors.teal,
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const DropdownFormScreen()),
                        ),
                      ),
                      _buildFeatureCard(
                        context,
                        'Date & Time',
                        Icons.calendar_today,
                        Colors.indigo,
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DateTimeFormScreen()),
                        ),
                      ),
                      _buildFeatureCard(
                        context,
                        'Controller Form',
                        Icons.control_camera,
                        Colors.amber,
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ControllerFormScreen()),
                        ),
                      ),
                      _buildFeatureCard(
                        context,
                        'Local Data',
                        Icons.storage,
                        Colors.brown,
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const LocalDataFormScreen()),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.withOpacity(0.8), color],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: Colors.white,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
