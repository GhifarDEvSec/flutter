import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  static const String _heroImage = 'images/farm-house.jpg';

  static const List<String> _galleryAssets = [
    'images/liburan-di-farmhouse.jpg',
    'images/photo3jpg.jpg',
    'images/farmhouse-lembang.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isWideScreen = constraints.maxWidth >= 800;

            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(
                          isWideScreen ? 16.0 : 0.0,
                        ),
                        child: SizedBox(
                          height: isWideScreen ? 380 : 240,
                          child: Image.asset(_heroImage, fit: BoxFit.cover),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 20.0),
                        child: const Text(
                          'Farm House Lembang',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 30.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: <Widget>[
                            Column(
                              children: const <Widget>[
                                Icon(Icons.calendar_today),
                                SizedBox(height: 8.0),
                                Text('Open Everyday'),
                              ],
                            ),
                            Column(
                              children: const <Widget>[
                                Icon(Icons.access_time),
                                SizedBox(height: 8.0),
                                Text('09.00 - 20.00'),
                              ],
                            ),
                            Column(
                              children: const <Widget>[
                                Icon(Icons.monetization_on),
                                SizedBox(height: 8.0),
                                Text('Rp 25.000'),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: const Text(
                          'Berada di jalur utama Bandung-Lembang, Farm House menjadi objek wisata yang tidak pernah sepi pengunjung. Selain karena letaknya strategis, kawasan ini juga menghadirkan nuansa wisata khas Eropa. Semua itu diterapkan dalam bentuk spot swafoto Instagramable.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16.0, height: 1.5),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          itemCount: _galleryAssets.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.0),
                                child: AspectRatio(
                                  aspectRatio: 16 / 10,
                                  child: Image.asset(
                                    _galleryAssets[index],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24.0),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
