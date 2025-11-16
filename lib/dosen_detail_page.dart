import 'package:flutter/material.dart';
import '../dosen.dart';

class DosenDetailPage extends StatelessWidget {
  final Dosen dosen;

  const DosenDetailPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(dosen.nama),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            children: [
              CircleAvatar(
                radius: screenWidth * 0.2,
                backgroundImage: NetworkImage(dosen.foto),
              ),
              const SizedBox(height: 20),
              Text(
                dosen.nama,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                dosen.keahlian,
                style: const TextStyle(
                    fontSize: 16, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 16),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.badge),
                        title: Text('NIP: ${dosen.nip}'),
                      ),
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: Text('Email: ${dosen.email}'),
                      ),
                      const Divider(),
                      Text(
                        dosen.deskripsi,
                        style: const TextStyle(fontSize: 14),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
