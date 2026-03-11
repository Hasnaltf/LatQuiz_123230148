import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {

  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<bool> added = List.generate(4, (index) => false);

  List movies = [
    {
      "title": "Frozen",
      "year": "2013",
      "genre": "Animation, Adventure, Family",
      "rating": "7.4",
      "image": "assets/images/movie1.jpg",
      "wiki": "https://id.wikipedia.org/wiki/Frozen_(film_2013)"
    },
    {
      "title": "Toy Story",
      "year": "1995",
      "genre": "Animation, Adventure, Comedy",
      "rating": "8.3",
      "image": "assets/images/movie2.jpg",
      "wiki": "https://id.wikipedia.org/wiki/Toy_Story"
    },
    {
      "title": "Finding Nemo",
      "year": "2003",
      "genre": "Animation, Adventure, Family",
      "rating": "8.2",
      "image": "assets/images/movie3.jpg",
      "wiki": "https://id.wikipedia.org/wiki/Finding_Nemo"
    },
    {
      "title": "The Lion King",
      "year": "1994",
      "genre": "Animation, Adventure, Drama",
      "rating": "8.5",
      "image": "assets/images/movie4.jpg",
      "wiki": "https://id.wikipedia.org/wiki/The_Lion_King"
    }
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Welcome, ${widget.username}!"),
        leading: Icon(Icons.menu),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: (){
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context)=> LoginPage()),
                (route)=> false,
              );
            },
          )
        ],
      ),

      body: ListView.builder(

        itemCount: movies.length,

        itemBuilder: (context, index) {

          var movie = movies[index];

          return Card(

            margin: const EdgeInsets.all(10),

            child: ListTile(

              leading: Image.asset(
                movie["image"],
                width: 50,
              ),

              title: Text("${movie["title"]} (${movie["year"]})"),

              subtitle: Text(
                  "${movie["genre"]} ⭐ ${movie["rating"]}"),

              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailPage(movie: movie),
                  ),
                );

              },

              trailing: OutlinedButton(

                style: OutlinedButton.styleFrom(
                  backgroundColor:
                      added[index] ? Colors.blue : Colors.white,
                ),

                onPressed: () {

                  setState(() {
                    added[index] = !added[index];
                  });

                },

                child: const Text("Add to List"),
              ),

            ),
          );
        },
      ),
    );
  }
}