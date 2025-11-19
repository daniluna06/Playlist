import 'package:flutter/material.dart';
import 'package:midterm/playlist_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PlaylistApp());
}

class PlaylistApp extends StatelessWidget {
  const PlaylistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PlaylistScreen(),
    );
  }
}

class PlaylistScreen extends StatelessWidget {
  final PlaylistData data = PlaylistData(); // Create PlaylistData instance

  PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color.fromARGB(255, 10, 42, 69),
                Colors.black,
              ],
              stops: [0.15, 0.6],
            ),
          ),
          child: Column(
            children: [
              const TopGrid(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: SongList(
                    songTitles: data.songTitles,
                    artistNames: data.artistNames,
                    albumCovers: data.albumCovers,
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

class TopGrid extends StatelessWidget {
  const TopGrid({super.key});

  @override
  Widget build(BuildContext context) {
    double imageSize = (MediaQuery.of(context).size.width * 0.24)
        .clamp(80.0, 150); // Responsive size
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 35),
      child: IntrinsicWidth(
        child: IntrinsicHeight(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), // Rounds outer edges
            ),
            clipBehavior: Clip.hardEdge, // don't overflow the rounded edges
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/ppg.jpg',
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.cover,
                    ),
                    Image.asset(
                      'assets/images/nr.jpg',
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/wlb.jpg',
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.cover,
                    ),
                    Image.asset(
                      'assets/images/ktcb.png',
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SongList extends StatefulWidget {
  const SongList({
    required this.songTitles,
    required this.artistNames,
    required this.albumCovers,
    super.key,
  });

  final List<String> songTitles;
  final List<String> artistNames;
  final List<String> albumCovers;

  @override
  _SongListState createState() => _SongListState();
}

class _SongListState extends State<SongList> {
  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "Jam Sesh",
            style: TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage("images/profpic.jpg"),
            ),
            SizedBox(width: 8),
            Text(
              "Dani",
              style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18.0, 5, 0, 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "2h 26min",
                style:
                    TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
              )
            ],
          ),
        ),
        SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.crop_square,
                        color: Colors.grey, size: 30),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.download,
                        color: Colors.grey, size: 30),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.person_add,
                        color: Colors.grey, size: 30),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert,
                        color: Colors.grey, size: 30),
                    onPressed: () {},
                  ),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shuffle,
                        color: Colors.white, size: 30),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(
                      isPlaying
                          ? Icons.pause_circle_filled
                          : Icons.play_circle_filled,
                      color: Colors.green,
                      size: 50,
                    ),
                    onPressed: () {
                      setState(() {
                        isPlaying = !isPlaying;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.add_box, color: Colors.grey, size: 63),
                onPressed: () {},
              ),
              Text(
                "Add to this playlist",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
            ],
          ),
        ),

        //// Bottom most part
        Expanded(
          child: ListView.builder(
            itemCount: widget.songTitles.length,
            itemBuilder: (context, index) {
              return Card(
                color: const Color.fromARGB(255, 28, 28, 28).withAlpha(50),
                margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 3),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(widget.albumCovers[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  title: Text(
                    widget.songTitles[index],
                    style: TextStyle(
                        color: index == 0 ? Colors.green : Colors.white),
                  ),
                  subtitle: Text(
                    widget.artistNames[index],
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                  trailing: const Icon(Icons.more_vert, color: Colors.white),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
