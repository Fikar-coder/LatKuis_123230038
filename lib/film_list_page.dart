import 'package:flutter/material.dart';
import 'film.dart';
import 'detail_film_page.dart';

class FilmListPage extends StatelessWidget {

  final List<Film> films = [

    Film(
      title: "Interstellar",
      year: "2014",
      genre: "Sci-Fi",
      rating: "8.6",
      director: "Christopher Nolan",
      actor: "Matthew McConaughey",
      synopsis: "Film tentang perjalanan luar angkasa mencari planet baru.",
      image: "https://upload.wikimedia.org/wikipedia/en/b/bc/Interstellar_film_poster.jpg",
      wiki: "https://en.wikipedia.org/wiki/Interstellar_(film)"
    ),

    Film(
      title: "Avengers Endgame",
      year: "2019",
      genre: "Action",
      rating: "8.4",
      director: "Russo Brothers",
      actor: "Robert Downey Jr",
      synopsis: "Superhero Marvel melawan Thanos.",
      image: "https://upload.wikimedia.org/wikipedia/en/0/0d/Avengers_Endgame_poster.jpg",
      wiki: "https://en.wikipedia.org/wiki/Avengers:_Endgame"
    ),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Daftar Film")),

      body: ListView.builder(

        itemCount: films.length,

        itemBuilder: (context, index){

          final film = films[index];

          return Card(
            margin: EdgeInsets.all(10),

            child: ListTile(

              leading: Image.network(
                film.image,
                width: 50,
              ),

              title: Text(film.title),

              subtitle: Text(
                "${film.year} | ${film.genre} | Rating ${film.rating}"
              ),

              trailing: ElevatedButton(
                child: Text("Tambah"),
                onPressed: (){},
              ),

              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context)=> DetailFilmPage(film: film),
                  )
                );
              },

            ),
          );

        },

      ),
    );
  }
}