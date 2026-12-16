import 'package:flutter/material.dart';

// Assignment 1
class Movie {
  final String title;
  final double rating;
  final String details;
  final String path;

  Movie({
    required this.title,
    required this.rating,
    required this.details,
    required this.path,
  });
}

List<Movie> movies = [
  Movie(
    title: 'The Odyssey',
    rating: 7.7,
    details: '2026 R 2h 52m',
    path: 'assets/Instagram • Сообщения.jpeg',
  ),
  Movie(
    title: 'Jane Eyre',
    rating: 7.2,
    details: '2016 PG 2h 5m',
    path: 'assets/a selection of graphic projects.jpeg',
  ),
  Movie(
    title: 'Dr. Strange',
    rating: 9.1,
    details: '2010 TV-14 1h 30m',
    path: 'assets/Sherlockology.jpeg',
  ),
  Movie(
    title: 'Stranger Things',
    rating: 8.7,
    details: '2016 TV-14 50m',
    path: 'assets/Stranger Things - Amien Juugo.jpeg',
  ),
  Movie(
    title: 'Interstellar',
    rating: 8.7,
    details: '2014 PG-13 2h 49m',
    path: 'assets/Interstellar Fanmade Poster by punmagneto on DeviantArt.jpeg',
  ),
  Movie(
    title: 'Ant-Man',
    rating: 7.3,
    details: '2015 PG-13 1h 57m',
    path: 'assets/Ant-Man - movie poster.jpeg',
  ),
  Movie(
    title: 'The Odyssey',
    rating: 6.9,
    details: '2019 PG-13 2h 10m',
    path: 'assets/Instagram • Сообщения.jpeg',
  ),
  Movie(
    title: 'Jane Eyre',
    rating: 7.5,
    details: '2020 R 1h 45m',
    path: 'assets/a selection of graphic projects.jpeg',
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.black,
              child: Column(
                crossAxisAlignment: .end,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/Screenshot 2026-12-11 020052.png',
                        height: 230,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        width: 60,
                        height: 60,
                        child: Icon(Icons.play_arrow, size: 50),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 10, bottom: 5, right: 50),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Dora and the lost city of gold',
                          style: TextStyle(color: Colors.white, fontSize: 13),
                        ),
                        SizedBox(height: 6),
                        Text(
                          '2019 PG-13 2h 7m',
                          style: TextStyle(color: Colors.grey, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              color: Color.fromARGB(47, 139, 139, 139),
              height: 210,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      'New Releases',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                  SizedBox(
                    height: 150,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.only(left: 12),
                      itemCount: 8,
                      itemBuilder: (context, index) => MoviePoster(
                        height: 90,
                        width: 80,
                        path: movies[index].path,
                      ),
                      separatorBuilder: (context, index) => SizedBox(width: 10),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Container(
              color: Color.fromARGB(47, 139, 139, 139),
              height: 250,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text(
                      'Recommended',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                  SizedBox(
                    height: 195,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.only(left: 10),
                      itemCount: movies.length,
                      itemBuilder: (context, index) =>
                          RecommendedPoster(movie: movies[index]),
                      separatorBuilder: (context, index) => SizedBox(width: 10),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MoviePoster extends StatelessWidget {
  final double width;
  final double height;
  final String path;
  const MoviePoster({
    super.key,
    required this.height,
    required this.width,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          Image.asset(
            path,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            width: 20,
            height: 25,
            decoration: BoxDecoration(color: Colors.black54),
            child: Icon(Icons.add, color: Colors.white, size: 16),
          ),
        ],
      ),
    );
  }
}

class RecommendedPoster extends StatelessWidget {
  final Movie movie;
  const RecommendedPoster({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      decoration: BoxDecoration(
        color: const Color.fromARGB(47, 139, 139, 139),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          MoviePoster(width: 80, height: 110, path: movie.path),
          Padding(
            padding: EdgeInsets.only(left: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star, size: 12, color: Colors.amber),
                    SizedBox(width: 2),
                    Text(
                      movie.rating.toString(),
                      style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                Text(
                  movie.title,
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
                SizedBox(height: 2),
                Text(
                  movie.details,
                  style: TextStyle(color: Colors.grey.shade400, fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
