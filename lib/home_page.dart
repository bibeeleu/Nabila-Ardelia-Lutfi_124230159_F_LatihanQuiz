import 'package:flutter/material.dart';
import 'vehicle.dart';
import 'detail_page.dart';
import 'login_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Konfirmasi Logout"),
          content: const Text("Logout Kembali ke Login?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), 
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); 
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 202, 166, 208),
      appBar: AppBar(
        title: Text("Selamat Datang, $username"),
        actions: [
          IconButton(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: vehicleList.isEmpty
          ? const Center(
              child: Text(
                "Tidak ada kendaraan tersedia",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: vehicleList.length,
              itemBuilder: (context, index) {
                final vehicle = vehicleList[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.network(
                      vehicle.imageUrls[0],
                      width: 80,
                      fit: BoxFit.cover,
                    ),
                    title: Text(vehicle.name),
                    subtitle: Text(vehicle.type),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(vehicle: vehicle),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
