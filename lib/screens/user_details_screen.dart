import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserDetailsScreen extends StatelessWidget {
  final UserModel user;

  const UserDetailsScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final bool isGoogle = user.signupType == SignupType.google;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        automaticallyImplyLeading: false, // Don't allow back after signup
        actions: [
          IconButton(
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            if (isGoogle && user.profilePhotoUrl != null)
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(user.profilePhotoUrl!),
              ),
            const SizedBox(height: 24),
            _buildDetailTile('Signup Type', user.signupType == SignupType.google ? 'Google' : 'Manual'),
            _buildDetailTile('Full Name', user.fullName),
            if (isGoogle && user.email != null) _buildDetailTile('Email', user.email!),
            if (!isGoogle) ...[
              if (user.username != null) _buildDetailTile('Username', user.username!),
              if (user.dateOfBirth != null) _buildDetailTile('Date of Birth', user.dateOfBirth!.toLocal().toString().split(' ')[0]),
              if (user.gender != null) _buildDetailTile('Gender', user.gender!),
              if (user.instagramUsername != null) _buildDetailTile('Instagram', user.instagramUsername!),
              if (user.youtubeChannelUsername != null) _buildDetailTile('YouTube', user.youtubeChannelUsername!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(fontSize: 18, color: Colors.black87)),
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
