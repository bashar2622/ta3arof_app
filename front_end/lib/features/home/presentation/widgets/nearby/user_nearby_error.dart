import 'package:flutter/material.dart';

class UsersErrorOverlay extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;

  const UsersErrorOverlay({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message ?? "حدث خطأ"),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text("إعادة المحاولة"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
