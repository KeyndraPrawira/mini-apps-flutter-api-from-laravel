import 'package:flutter/material.dart';
import 'package:mini_apps/models/kios_model.dart';
import 'package:mini_apps/models/post_model.dart';
import 'package:mini_apps/pages/content/product_screen.dart';
import 'package:mini_apps/services/kios_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final kiosService = KiosService();
  late Future<KiosModel> _kiosList;

  @override
  void initState() {
    super.initState();
    _kiosList = kiosService.listKios();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Beranda Kios')),
              body: FutureBuilder<KiosModel>(
          future: _kiosList,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.data!.isEmpty) {
              return Center(child: Text('Tidak ada kios'));
            }

            final kiosList = snapshot.data!.data!; // ini baru list kios

            return GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // jumlah kolom
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 3/3, // lebih tinggi biar muat foto + teks
              ),
              itemCount: kiosList.length,
              itemBuilder: (context, index) {
                final kios = kiosList[index];
                return InkWell( 
                  onTap: () {
                    Navigator.push(context, 
                      MaterialPageRoute(
                        builder: (context) => ProdukPage(
                          idKios : kios.id
                        )
                      ),
                    );
                  },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // biar foto full lebar
                    children: [
                     ClipRRect(
                          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                          child: SizedBox(
                            height: 120, // tinggi fix, bisa kamu atur sesuai selera
                            width: double.infinity,
                            child: kios.gambarkios != null
                                ? Image.network(
                                    kios.gambarkios!,
                                    fit: BoxFit.cover, // crop gambar biar muat
                                  )
                                : Icon(Icons.store, size: 50),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          kios.nama ?? 'Tidak ada nama',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                )
                );
              },
            );

          },
        )


    );
  }
}
