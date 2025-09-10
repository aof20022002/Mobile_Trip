import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_first_app/config/config.dart';
import 'package:my_first_app/model/res/TripIdxGetResponse.dart';

// ignore: must_be_immutable
class TripPage extends StatefulWidget {
  int id = 0;
  TripPage({super.key, required this.id});

  @override
  State<TripPage> createState() => _TripPageState();
}

class _TripPageState extends State<TripPage> {
  String url = '';
  late TripIdxGetResponse TripIdRes;
  late Future<void> loadData;

  @override
  void initState() {
    super.initState();
    loadData = loadDataAsync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('รายละเอียดทริป')),
      body: FutureBuilder(
        future: loadData,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('เกิดข้อผิดพลาด: ${snapshot.error}'));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  TripIdRes.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(TripIdRes.country, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Image.network(
                  TripIdRes.coverimage,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'ราคา: ${TripIdRes.price} บาท',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'โซน: ${TripIdRes.destinationZone}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(TripIdRes.detail, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                Center(
                  child: FilledButton(
                    onPressed: () {},
                    child: const Text('จองเลย !!!'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> loadDataAsync() async {
    var config = await Configuration.getConfig();
    url = config['apiEndpoint'];
    var res = await http.get(Uri.parse('$url/trips/${widget.id}'));
    log(res.body);
    TripIdRes = tripIdxResponseFromJson(res.body);
    log(res.body.toString());
  }
}
