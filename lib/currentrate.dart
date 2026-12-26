import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Currentrate extends StatelessWidget {
  const Currentrate({super.key});

  Future<Map<String, dynamic>> fetchRates() async {
    final response = await http.get(Uri.parse(
        'https://api.exconvert.com/fetchAll?access_key=b9b92cb8-7525ec25-c2ae912f-30e4cf38&from=USD'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      // Print the full API response to understand its structure
      print('Full API Response: $data');
      
      // Check different possible structures of the API response
      if (data.containsKey('rates')) {
        return data['rates'];
      } else if (data.containsKey('data')) {
        return data['data'];
      } else if (data.containsKey('result')) {
        return data['result'];
      } else {
        // If none of the common keys exist, return the data itself
        return data;
      }
    } else {
      throw Exception('Failed to load currency rates. Status code: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    const appBarGradient = LinearGradient(
      colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(gradient: appBarGradient),
          ),
          elevation: 6,
          centerTitle: true,
          title: const Text(
            "💰 Current Rate",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.3,
              color: Colors.white,
              shadows: [
                Shadow(
                  offset: Offset(1.5, 1.5),
                  blurRadius: 3,
                  color: Colors.black38,
                ),
              ],
            ),
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
          ),
        ),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: fetchRates(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Color(0xFF1976D2)));
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 50),
                  const SizedBox(height: 16),
                  Text(
                    "Error: ${snapshot.error}",
                    style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      // Retry the API call
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const Currentrate()),
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            final rates = snapshot.data!;
            
            // Get all currency codes and sort them alphabetically
            final currencyCodes = rates.keys.toList()..sort();
            
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Base Currency: USD",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0D47A1),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.builder(
                      itemCount: currencyCodes.length,
                      itemBuilder: (context, index) {
                        final currencyCode = currencyCodes[index];
                        final rate = rates[currencyCode] is double 
                            ? rates[currencyCode] 
                            : (rates[currencyCode] is int 
                                ? (rates[currencyCode] as int).toDouble() 
                                : 0.0);
                                
                        return RateTile(
                          currency: "USD to $currencyCode", 
                          rate: rate
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Last Updated:",
                    style: TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    DateTime.now().toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const Center(
              child: Text(
                "No data available",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            );
          }
        },
      ),
    );
  }
}

class RateTile extends StatelessWidget {
  final String currency;
  final double rate;

  const RateTile({required this.currency, required this.rate, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: const [
              Color.fromARGB(255, 41, 118, 181),
              Color(0xFF2196F3)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          title: Text(
            currency,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          trailing: Text(
            rate.toStringAsFixed(6), // Increased decimal places for exchange rates
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              letterSpacing: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}