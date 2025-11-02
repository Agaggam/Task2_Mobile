import 'package:flutter/material.dart';
import 'main.dart'; 
import 'seat_selection_screen.dart';

class TheaterListScreen extends StatefulWidget {
  const TheaterListScreen({super.key});

  @override
  State<TheaterListScreen> createState() => _TheaterListScreenState();
}

class _TheaterListScreenState extends State<TheaterListScreen> {
  final String _currentCity = "MEDAN";

  final List<String> cinemas = [
    "CENTRE POINT XXI (CP MALL)",
    "HERMES XXI",
    "DELIPARK XXI",
    "CGV FOCAL POINT",
    "CINEPOLIS SUN PLAZA",
    "MANHATTAN XXI",
  ];

  final Map<String, List<Map<String, String>>> dummyShowtimes = {
    "CENTRE POINT XXI (CP MALL)": [
      {"movie": "Dune: Part Three", "time": "12:00"},
      {"movie": "Dune: Part Three", "time": "15:00"},
      {"movie": "Inside Out 2", "time": "13:00"},
    ],
    "HERMES XXI": [
      {"movie": "A Quiet Place: Day One", "time": "14:00"},
      {"movie": "A Quiet Place: Day One", "time": "16:30"},
    ],
    "DELIPARK XXI": [
      {"movie": "Deadpool & Wolverine", "time": "12:15"},
      {"movie": "Deadpool & Wolverine", "time": "14:45"},
      {"movie": "Deadpool & Wolverine", "time": "17:15"},
    ],
    "CGV FOCAL POINT": [
      {"movie": "Twisters", "time": "13:30"},
      {"movie": "Inside Out 2", "time": "14:00"},
    ],
    "CINEPOLIS SUN PLAZA": [
      {"movie": "Godzilla x Kong", "time": "12:45"},
      {"movie": "Godzilla x Kong", "time": "15:15"},
    ],
    "MANHATTAN XXI": [
      {"movie": "Kingdom of the Planet of the Apes", "time": "19:00"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: buildLightTheme(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("THEATER"),
          backgroundColor: Theme.of(context).cardColor,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
            },
          ),
        ),
        body: Column(
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Row(
                children: [
                  Icon(Icons.location_on,
                      color: Theme.of(context).hintColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    _currentCity,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      // Warna teks diambil dari Tema
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_drop_down,
                      color: Theme.of(context).hintColor),
                ],
              ),
            ),
            Divider(color: Theme.of(context).dividerColor, height: 1, thickness: 1),

            Expanded(
              child: ListView.builder(
                itemCount: cinemas.length,
                itemBuilder: (context, index) {
                  final cinemaName = cinemas[index];
                  final showtimes = dummyShowtimes[cinemaName] ?? [];

                  return Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: ExpansionTile(
                      title: Text(
                        cinemaName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Theme.of(context).textTheme.bodyLarge!.color,
                        ),
                      ),
                      iconColor: Theme.of(context).textTheme.bodyLarge!.color,
                      collapsedIconColor: Theme.of(context).hintColor,
                      children: showtimes.map((show) {
                        return ListTile(
                          title: Text(show['movie']!),
                          trailing: Text(show['time']!),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SeatSelectionScreen(
                                  cinemaName: cinemaName,
                                  movieTitle: show['movie']!,
                                  showtime: show['time']!,
                                ),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

