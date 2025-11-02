import 'package:flutter/material.dart';
import 'main.dart'; 

enum SeatStatus { available, taken, selected }

class SeatSelectionScreen extends StatefulWidget {
  final String cinemaName;
  final String movieTitle;
  final String showtime;

  const SeatSelectionScreen({
    super.key,
    required this.cinemaName,
    required this.movieTitle,
    required this.showtime,
  });

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  
  final Set<String> takenSeats = {
    'A3', 'A4', 'B5', 'C6', 'C7', 'F10', 'G8', 'G9', 'G10', 'L1', 'L2'
  };
  final Set<String> selectedSeats = {};
  final List<String> rowLabels = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'J', 'K', 'L'];
  final int seatsPerRow = 10;

  void _onSeatTap(String seatId, SeatStatus status) {
    if (status == SeatStatus.taken) {
      return;
    }
    setState(() {
      if (selectedSeats.contains(seatId)) {
        selectedSeats.remove(seatId);
      } else {
        selectedSeats.add(seatId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: buildLightTheme(),
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.cinemaName, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(
                "${widget.movieTitle} | ${widget.showtime}",
                style: TextStyle(fontSize: 14, color: Theme.of(context).hintColor),
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            _buildLegend(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildSeatGrid(), 
                    const SizedBox(height: 24),
                    _buildScreenDisplay(), 
                  ],
                ),
              ),
            ),
            _buildSummary(),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend() {
    return Builder(
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _legendItem(Theme.of(context).cardColor, "Tersedia"),
              _legendItem(Colors.grey.shade300, "Tidak Tersedia"),
              _legendItem(Theme.of(context).primaryColor, "Pilihanmu"),
            ],
          ),
        );
      }
    );
  }

  Widget _legendItem(Color color, String text) {
    return Builder(
      builder: (context) {
        return Row(
          children: [
            Container(
              width: 16, height: 16,
              decoration: BoxDecoration( 
                color: color,
                border: Border.all(color: Colors.grey.shade400)
              ),
            ),
            const SizedBox(width: 8),
            Text(text, style: TextStyle(color: Theme.of(context).hintColor)),
          ],
        );
      }
    );
  }

  Widget _buildSeatGrid() {
    return Builder(
      builder: (context) {
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: seatsPerRow + 1,
            mainAxisSpacing: 8.0,
            crossAxisSpacing: 8.0,
          ),
          itemCount: rowLabels.length * (seatsPerRow + 1),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            
            final int row = index ~/ (seatsPerRow + 1);
            final int col = index % (seatsPerRow + 1);

            if (col == 0) {
              return Center(
                child: Text(
                  rowLabels[row],
                  style: TextStyle(color: Theme.of(context).hintColor, fontWeight: FontWeight.bold),
                ),
              );
            }

            final String seatId = '${rowLabels[row]}${col}';
            final SeatStatus status;

            if (takenSeats.contains(seatId)) {
              status = SeatStatus.taken;
            } else if (selectedSeats.contains(seatId)) {
              status = SeatStatus.selected;
            } else {
              status = SeatStatus.available;
            }

            return _buildSeat(seatId, status);
          },
        );
      }
    );
  }

  Widget _buildSeat(String seatId, SeatStatus status) {
    return Builder(
      builder: (context) {
        Color color = Theme.of(context).cardColor; 
        Color textColor = Theme.of(context).textTheme.bodyLarge!.color!; 

        if (status == SeatStatus.taken) {
          color = Colors.grey.shade300; 
          textColor = Colors.grey.shade500;
        } else if (status == SeatStatus.selected) {
          color = Theme.of(context).primaryColor; 
          textColor = Colors.white; 
        }

        return InkWell(
          onTap: () => _onSeatTap(seatId, status),
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4.0),
              border: Border.all(color: Colors.grey.shade400)
            ),
            child: Center(
              child: Text(
                seatId, 
                style: TextStyle(
                  color: textColor,
                  fontSize: 10,
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildScreenDisplay() {
    return Builder(
      builder: (context) {
        return Container(
          width: double.infinity,
          height: 30,
          decoration: BoxDecoration(
            color: Theme.of(context).hintColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.0),
              topRight: Radius.circular(15.0),
            ),
          ),
          child: Center(
            child: Text(
              "LAYAR BIOSKOP",
              style: TextStyle(color: Theme.of(context).scaffoldBackgroundColor, fontWeight: FontWeight.bold),
            ),
          ),
        );
      }
    );
  }

  Widget _buildSummary() {
    return Builder(
      builder: (context) {
        
        List<String> seatList = selectedSeats.toList(); 
        seatList.sort(); 
        String selectedSeatsText = seatList.join(', '); 

        if (selectedSeatsText.isEmpty) {
          selectedSeatsText = "Kursi belum dipilih";
        }

        return Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            border: Border(top: BorderSide(color: Theme.of(context).dividerColor))
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("TOTAL HARGA", style: TextStyle(color: Theme.of(context).hintColor)),
                      Text("Rp -", style: TextStyle(color: Theme.of(context).textTheme.bodyLarge!.color, fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("TEMPAT DUDUK", style: TextStyle(color: Theme.of(context).hintColor)),
                      Text(
                        selectedSeatsText, 
                        style: TextStyle(color: Theme.of(context).textTheme.bodyLarge!.color, fontSize: 16, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: selectedSeats.isEmpty ? null : () { 
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text("Ringkasan Order"),
              ),
            ],
          ),
        );
      }
    );
  }
}

