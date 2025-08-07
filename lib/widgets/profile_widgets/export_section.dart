import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExportSection extends StatelessWidget {
  const ExportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight:Radius.circular(10) )
            ),
            height: 45,
            width: Get.width,
            child: Center(child: Text("Export",style: TextStyle(fontWeight: FontWeight.bold),)),
          ),
          ListTile(
            leading: const Icon(Icons.picture_as_pdf,color: Colors.purple,),
            title: const Text("Export Report"),
            trailing: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: Colors.purple), child: const Text("Export",style: TextStyle(color: Colors.white),)),
          ),
          ListTile(
            leading: const Icon(Icons.share,color: Colors.purple,),
            title: const Text("Share on WhatsApp"),
            trailing: OutlinedButton(onPressed: () {}, child: const Text("Share")),
          ),
        ],
      ),
    );
  }
}