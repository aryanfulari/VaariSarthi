import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  bool _isSosActive = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency SOS'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            _buildSosButton(),
            const SizedBox(height: 60),
            _buildEmergencyContacts(),
            const SizedBox(height: 40),
            _buildLocationInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildSosButton() {
    return GestureDetector(
      onLongPress: () {
        setState(() {
          _isSosActive = !_isSosActive;
        });
        if (_isSosActive) {
          _showSosDialog();
        }
      },
      child: Container(
        height: 200,
        width: 200,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isSosActive ? Colors.red : Colors.red.withAlpha((0.1 * 255).toInt()),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withAlpha(((_isSosActive ? 0.5 : 0.2) * 255).toInt()),
              blurRadius: 30,
              spreadRadius: 10,
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.warning_amber_rounded,
                size: 60,
                color: _isSosActive ? Colors.white : Colors.red,
              ),
              const SizedBox(height: 10),
              Text(
                'SOS',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: _isSosActive ? Colors.white : Colors.red,
                ),
              ),
              Text(
                _isSosActive ? 'ACTIVE' : 'HOLD TO START',
                style: TextStyle(
                  fontSize: 12,
                  color: _isSosActive ? Colors.white70 : Colors.red[300],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyContacts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Emergency Contacts', style: Theme.of(context).textTheme.titleLarge),
            TextButton(onPressed: () {}, child: const Text('Edit')),
          ],
        ),
        const SizedBox(height: 16),
        _buildContactTile('Police Helpline', '100', Icons.local_police),
        _buildContactTile('Ambulance', '102', Icons.medical_services),
        _buildContactTile('Family - Ramesh', '+91 9876543210', Icons.person),
      ],
    );
  }

  Widget _buildContactTile(String name, String phone, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.secondaryColor,
          child: Icon(icon, color: AppTheme.primaryColor),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(phone),
        trailing: IconButton(
          icon: const Icon(Icons.phone, color: Colors.green),
          onPressed: () {},
        ),
      ),
    );
  }

  Widget _buildLocationInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.secondaryColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: AppTheme.primaryColor, size: 30),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Current Location', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('Pandharpur Highway, near Saswad', style: TextStyle(color: AppTheme.textSecondary)),
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.share, color: AppTheme.primaryColor)),
        ],
      ),
    );
  }

  void _showSosDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('SOS Activated'),
        content: const Text('Your location has been shared with emergency contacts. Help is on the way.'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => _isSosActive = false);
              Navigator.pop(context);
            },
            child: const Text('CANCEL SOS', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
