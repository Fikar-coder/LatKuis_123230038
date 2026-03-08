import 'package:flutter/material.dart';
import 'film.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailFilmPage extends StatefulWidget {

  final Film film;

  DetailFilmPage({required this.film});

  @override
  _DetailFilmPageState createState() => _DetailFilmPageState();
}

class _DetailFilmPageState extends State<DetailFilmPage> {

  bool added = false;

  @override
  Widget build(BuildContext context) {

    final film = widget.film;

    return Scaffold(

      appBar: AppBar(title: Text(film.title)),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.network(film.image),

            SizedBox(height: 20),

            Text(
              film.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            Text("Tahun: ${film.year}"),
            Text("Genre: ${film.genre}"),
            Text("Sutradara: ${film.director}"),
            Text("Pemeran: ${film.actor}"),
            Text("Rating: ${film.rating}"),

            SizedBox(height: 10),

            Text("Sinopsis"),
            Text(film.synopsis),

            SizedBox(height: 20),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: added ? Colors.blue : Colors.white,
                foregroundColor: added ? Colors.white : Colors.black,
                side: BorderSide(color: Colors.grey),
              ),

              onPressed: (){
                setState(() {
                  added = true;
                });
              },

              child: Text("Tambahkan ke Daftar"),

            ),

            SizedBox(height: 10),

            ElevatedButton(

              onPressed: () async {

                final url = Uri.parse(film.wiki);

                await launchUrl(url);

              },

              child: Text("Buka Wikipedia"),

            )

          ],
        ),
      ),
    );
  }
}