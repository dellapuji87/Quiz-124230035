import 'package:flutter/material.dart';
import 'package:kuis/models/animal_data.dart';
import 'package:url_launcher/url_launcher.dart'; 

class DetailPage extends StatelessWidget {
  final int index;
  const DetailPage({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final animal = dummyAnimals[index]; // Simpan data movie untuk kemudahan akses

    // Fungsi untuk membuka URL
    Future<void> _launchURL() async {
      if (await canLaunchUrl(Uri.parse(animal.wikipedia))) {
        await launchUrl(Uri.parse(animal.wikipedia));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal membuka link: ${animal.wikipedia}')),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(animal.name),
        actions: [
          IconButton(
            onPressed: () {
            },
            icon: Icon(Icons.favorite, color: Colors.red), //ini gmn nampilinnya
          ),
        ], // AppBar menampilkan nama
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 300, // Tinggi tetap untuk gambar (bisa disesuaikan)
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
                child: Image.network(
                  animal.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.error, color: Colors.red);
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Text(
                    "Nama : ${animal.name}",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text("Type : ${animal.type}"),
                  SizedBox(height: 8),
                  Text("Weight : ${animal.weight}"),
                  SizedBox(height: 8),
                  Text("Habitat : ${animal.habitat.join(', ')}"),
                  SizedBox(height: 8),
                  Text("Height : ${animal.height}"),
                  SizedBox(height: 8),
                  Text("Activities: ${animal.activities.join(', ')}"),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _launchURL,
                    child: Text("Lihat di Wikipedia"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}