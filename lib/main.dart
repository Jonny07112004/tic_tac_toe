import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<String> xandZero = [
    '',
    '',
    '',
    '',
    '',
    '',
    '',
    '',
    '',
  ];
  bool xzero = true;
  var textcolor = const TextStyle(color: Colors.white, fontSize: 20);

  int winnercountx = 0;
  int winnercounto = 0;
  int filledboxes = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: Column(
        children: [
          Expanded(
              child: Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Player X',
                        style: textcolor,
                      ),
                      Text(winnercountx.toString(), style: textcolor),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Player X',
                        style: textcolor,
                      ),
                      Text(
                        winnercounto.toString(),
                        style: textcolor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
          Expanded(
            flex: 3,
            child: GridView.builder(
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      _tapped(index);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade700)),
                      child: Center(
                        child: Text(
                          xandZero[index],
                          style: const TextStyle(
                              color: Colors.white, fontSize: 40),
                        ),
                      ),
                    ),
                  );
                }),
          ),
          Expanded(child: Container()),
        ],
      ),
    );
  }

  //alternating bewteen o and 1
  void _tapped(int index) {
    setState(() {
      if (xzero && xandZero[index] == '') {
        xandZero[index] = 'o';
        xzero = false;
        filledboxes++;
      } else if (!xzero && xandZero[index] == '') {
        xandZero[index] = 'x';
        xzero = true;
        filledboxes++;
      }

      checkwinner();
    });
  }

  //winner checking
  void checkwinner() {
    if (xandZero[0] == xandZero[1] &&
        xandZero[0] == xandZero[2] &&
        xandZero[0] != '') {
      _windialog(xandZero[0]);
    }

    if (xandZero[3] == xandZero[4] &&
        xandZero[3] == xandZero[5] &&
        xandZero[3] != '') {
      _windialog(xandZero[3]);
    }

    if (xandZero[6] == xandZero[7] &&
        xandZero[6] == xandZero[8] &&
        xandZero[6] != '') {
      _windialog(xandZero[6]);
    }

    if (xandZero[0] == xandZero[3] &&
        xandZero[0] == xandZero[6] &&
        xandZero[0] != '') {
      _windialog(xandZero[0]);
    }

    if (xandZero[1] == xandZero[4] &&
        xandZero[1] == xandZero[7] &&
        xandZero[1] != '') {
      _windialog(xandZero[1]);
    }

    if (xandZero[2] == xandZero[5] &&
        xandZero[2] == xandZero[8] &&
        xandZero[2] != '') {
      _windialog(xandZero[2]);
    }

    if (xandZero[0] == xandZero[4] &&
        xandZero[0] == xandZero[8] &&
        xandZero[0] != '') {
      _windialog(xandZero[0]);
    }
    if (xandZero[2] == xandZero[4] &&
        xandZero[2] == xandZero[6] &&
        xandZero[2] != '') {
      _windialog(xandZero[2]);
    } else if (filledboxes == 9) {
      _showdrawdialog();
    }
  }

  void _showdrawdialog() {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext constex) {
          return AlertDialog(
            title: const Text('DRAW'),
            actions: <Widget>[
              MaterialButton(
                onPressed: () {
                  _clearboard();
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Play Again!',
                  style: TextStyle(color: Colors.blue),
                ),
              )
            ],
          );
        });
  }

  //winner display
  void _windialog(String winner) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext constex) {
          return AlertDialog(
            title: Text('Winner is $winner'),
            actions: <Widget>[
              MaterialButton(
                onPressed: () {
                  _clearboard();
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'Play Again!',
                  style: TextStyle(color: Colors.blue),
                ),
              )
            ],
          );
        });
    if (winner == 'o') {
      winnercounto++;
    }

    if (winner == 'x') {
      winnercountx++;
    }
  }

  void _clearboard() {
    setState(() {
      for (int i = 0; i < 9; i++) {
        xandZero[i] = '';
      }
    });
    filledboxes = 0;
  }
}
