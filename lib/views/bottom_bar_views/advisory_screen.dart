import 'package:flutter/material.dart';

class AdvisoryScreen extends StatefulWidget {
  const AdvisoryScreen({Key? key}) : super(key: key);

  @override
  State<AdvisoryScreen> createState() => _AdvisoryScreenState();
}

class _AdvisoryScreenState extends State<AdvisoryScreen> {
  bool isMapView = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {},
        ),
        title: const Text('Advisory'),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Toggle Button: Map View / List View
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isMapView = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isMapView ? const Color(0xFF2E7D32) : Colors.transparent,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const Text(
                        "Map View",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isMapView = false;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: !isMapView ? const Color(0xFF2E7D32) : Colors.transparent,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const Text(
                        "List View",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Conditional Rendering
          if (isMapView)
            const Expanded(child: MapView())
          else
            const Expanded(child: ListViewPage()),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        onTap: (index) {},
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Reports"),
          BottomNavigationBarItem(icon: Icon(Icons.grass), label: "Advisory"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
        ],
      ),
    );
  }
}



class MapView extends StatelessWidget {
  const MapView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background Map Image (you can use AssetImage or NetworkImage)
        Image.network(
          'https://readdy.ai/api/search-image?query=A%20beautiful%20farm%20landscape%20with%20green%20fields%2C%20modern%20farming%20technology%20visible%20in%20the%20background%2C%20tractors%20working%20in%20distance%2C%20clear%20blue%20sky%2C%20sun%20shining%2C%20showing%20both%20traditional%20and%20smart%20farming%20elements%2C%20perfect%20for%20a%20farm%20management%20system%20hero%20image%2C%20professional%20photography%2C%20high%20quality&width=1920&height=800&seq=agro1&orientation=landscape',
          fit: BoxFit.cover,
        ),

        // Your Location Marker
        Positioned(
          top: MediaQuery.of(context).size.height * 0.2,
          left: MediaQuery.of(context).size.width * 0.5,
          child: Transform.translate(
            offset: const Offset(-12, -12),
            child: Column(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFF2E7D32),
                    shape: BoxShape.circle,
                    border: Border.fromBorderSide(BorderSide(color: Colors.white, width: 2)),
                  ),
                  child: const Center(
                    child: Icon(Icons.location_on, size: 12, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4)],
                  ),
                  child: const Text("Your Location", style: TextStyle(fontSize: 10)),
                ),
              ],
            ),
          ),
        ),

        // Government Office Marker
        Positioned(
          top: MediaQuery.of(context).size.height * 0.33,
          left: MediaQuery.of(context).size.width * 0.33,
          child: Transform.translate(
            offset: const Offset(-12, -12),
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.fromBorderSide(BorderSide(color: Colors.white, width: 2)),
              ),
              child: const Center(
                child: Icon(Icons.local_hospital, size: 12, color: Colors.white),
              ),
            ),
          ),
        ),

        // Plant Marker
        Positioned(
          top: MediaQuery.of(context).size.height * 0.66,
          right: MediaQuery.of(context).size.width * 0.33,
          child: Transform.translate(
            offset: const Offset(-12, -12),
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
                border: Border.fromBorderSide(BorderSide(color: Colors.white, width: 2)),
              ),
              child: const Center(
                child: Icon(Icons.grass, size: 12, color: Colors.white),
              ),
            ),
          ),
        ),

        // Store Marker
        Positioned(
          bottom: MediaQuery.of(context).size.height * 0.25,
          right: MediaQuery.of(context).size.width * 0.25,
          child: Transform.translate(
            offset: const Offset(-12, -12),
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
                border: Border.fromBorderSide(BorderSide(color: Colors.white, width: 2)),
              ),
              child: const Center(
                child: Icon(Icons.store, size: 12, color: Colors.white),
              ),
            ),
          ),
        ),

        // Map Controls
        const Positioned(
          bottom: 16,
          right: 16,
          child: MapControls(),
        )
      ],
    );
  }
}

class MapControls extends StatelessWidget {
  const MapControls({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4)],
      ),
      child: Column(
        children: [
          IconButton(
            iconSize: 20,
            icon: const Icon(Icons.add_location_alt),
            onPressed: () {},
          ),
          IconButton(
            iconSize: 20,
            icon: const Icon(Icons.zoom_in_map),
            onPressed: () {},
          ),
          IconButton(
            iconSize: 20,
            icon: const Icon(Icons.layers),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class ListViewPage extends StatelessWidget {
  const ListViewPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          advisoryCard("Soil Health Advisory", Icons.grass, "Get personalized soil health reports and recommendations for better yield.", context),
          advisoryCard("Weather Forecast", Icons.cloud, "Accurate weather forecast to plan your farming activities efficiently.", context),
          advisoryCard("Pest & Disease Control", Icons.bug_report, "Identify common pests and get treatment suggestions from experts.", context),
          advisoryCard("Market Prices", Icons.attach_money, "Check current market prices for your crops and optimize profits.", context),
          advisoryCard("Crop Rotation Tips", Icons.agriculture, "Learn the best crop rotation techniques for sustainable farming.", context),
        ],
      ),
    );
  }

  Widget advisoryCard(String title, IconData icon, String description, BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: const Color(0xFF2E7D32)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(description, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}




