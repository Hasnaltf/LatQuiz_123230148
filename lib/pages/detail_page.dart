import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'login_page.dart';

class DetailPage extends StatelessWidget {

  final Map movie;

  const DetailPage({super.key, required this.movie});

  Future<void> openWikipedia() async {

    final Uri url = Uri.parse(movie["wiki"]);

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Movie Details"),
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: (){
            Navigator.pop(context);
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: (){
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context)=> const LoginPage()),
                (route)=> false,
              );
            },
          )
        ],
      ),

      body: Center(

        child: SingleChildScrollView(

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [

              Image.asset(
                movie["image"],
                width: 250,
              ),

              const SizedBox(height: 20),

              Text(
                "${movie["title"]} (${movie["year"]})",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Genre: ${movie["genre"]}",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 10),

              Text(
                "⭐ Rating ${movie["rating"]}/10",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: openWikipedia,
                child: const Text("Go to Wikipedia"),
              ),

              const SizedBox(height: 15),

            ],
          ),
        ),
      ),
    );
  }
}