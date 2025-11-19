// A class that contains a list of song titles
class PlaylistData {
  // A list of Strings containing song titles.
  List<String> get songTitles => songs.map((song) => song.songTitle).toList();

  List<String> get artistNames => songs.map((song) => song.artistName).toList();

  List<String> get albumCovers => songs.map((song) => song.albumCover).toList();

// A list of Playlist objects
  final List<Playlist> songs = const [
    Playlist(
        songTitle: "Colibrí",
        artistName: "Sabino",
        albumCover: "assets/images/ppg.jpg"),
    Playlist(
        songTitle: "Good Riddance",
        artistName: "Green Day",
        albumCover: "assets/images/nr.jpg"),
    Playlist(
        songTitle: "Almost (Sweet Music)",
        artistName: "Hozier",
        albumCover: "assets/images/wlb.jpg"),
    Playlist(
        songTitle: "Chevrolet",
        artistName: "Dustin Lynch",
        albumCover: "assets/images/ktcb.png"),
    Playlist(
        songTitle: "Amour Plastique",
        artistName: "Adele Castillon",
        albumCover: "assets/images/ap.jpg"),
    Playlist(
        songTitle: "Savin' Me",
        artistName: "Nickleback",
        albumCover: "assets/images/atrr.jpg"),
    Playlist(
        songTitle: "San Lucas",
        artistName: "Kevin Kaarl",
        albumCover: "assets/images/sl.jpg"),
    Playlist(
        songTitle: "La Distancia",
        artistName: "Manuel Medrano",
        albumCover: "assets/images/eno.jpg"),
    Playlist(
        songTitle: "Plastic Bag",
        artistName: "Ed Sheeran",
        albumCover: "assets/images/av.jpg"),
    Playlist(
        songTitle: "1985",
        artistName: "Bowling for Soup",
        albumCover: "assets/images/bfs.jpg"),
    Playlist(
        songTitle: "What's Your Country Song",
        artistName: "Thomas Rhett",
        albumCover: "assets/images/ca.jpg"),
    Playlist(
        songTitle: "Bella",
        artistName: "Ernia",
        albumCover: "assets/images/cuuu.jpg"),
    Playlist(
        songTitle: "Savior",
        artistName: "Rise Against",
        albumCover: "assets/images/atr.jpg"),
  ];
}

// A data class that holds a song title, artist name, album name, and track number

class Playlist {
  const Playlist(
      {required this.songTitle,
      required this.artistName,
      required this.albumCover});

  final String songTitle;
  final String artistName;
  final String albumCover;
}
