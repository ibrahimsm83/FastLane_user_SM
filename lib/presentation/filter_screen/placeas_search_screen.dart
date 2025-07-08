import 'dart:convert' as convert;
import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'controller.dart'; // your FilterController

class PlaceSearchScreen extends StatefulWidget {
  final FilterController controller;
  const PlaceSearchScreen({super.key, required this.controller});

  @override
  State<PlaceSearchScreen> createState() => _PlaceSearchScreenState();
}

class _PlaceSearchScreenState extends State<PlaceSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<String> results = [];
  bool isLoading = false;

  Future<void> fetchPlaces(String query) async {
    if (query.isEmpty) return;
    setState(() {
      isLoading = true;
    });
print(widget.controller.googleApiKey);
    final url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$query&types=(cities)&key=${widget.controller.googleApiKey}";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final json = convert.jsonDecode(response.body);
      final predictions = json['predictions'] as List;
      setState(() {
        results = predictions
            .map((e) => e['description'] as String)
            .toList();
      });
    }
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      appBar: AppBar(

        title:  Text("Search Location",style: getboldStyle(color: ColorManager.kWhiteColor,fontSize: 16),),
        backgroundColor: Colors.transparent,
     leading: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: ColorManager.kHintTextColor,
          shape: BoxShape.circle,
        ),
        child: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
        ),
      ),
    ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              onChanged: (key)async{
                if(key.length>2){
                 await fetchPlaces(key);
                }
              },
              decoration: InputDecoration(
                hintText: "Type city...",
                hintStyle: const TextStyle(color: Colors.grey),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search, color: Colors.white),
                  onPressed: () => fetchPlaces(_searchController.text),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white),
                ),
              ),
              onSubmitted: fetchPlaces,
            ),
            const SizedBox(height: 20),
            if (isLoading) const CircularProgressIndicator(color: Colors.white),
            Expanded(
              child: ListView.builder(
                itemCount: results.length,
                itemBuilder: (context, index) {
                  final place = results[index];
                  return ListTile(
                    title: Text(place, style: const TextStyle(color: Colors.white)),
                    onTap: () {
                      Get.back(result: place);
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
