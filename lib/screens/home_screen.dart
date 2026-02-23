import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_budget_tracker/providers/auth_provider.dart'; 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الصفحة الرئيسية'), actions: [
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () => context.read<AuthProvider>().logout(),
        ),
      ]),
      body: const Center(child: Text('مرحباً!')),
    );
  }
}