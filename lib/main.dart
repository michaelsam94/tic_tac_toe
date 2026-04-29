import 'package:flutter/material.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          brightness: Brightness.light,
          primary: const Color(0xFF1B5E20),
        ),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}

enum Player { x, o }

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int size = 3;
  late List<List<Player?>> _board;
  Player _currentPlayer = Player.x;
  Player? _winner;
  bool _gameOver = false;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    setState(() {
      _board = List.generate(size, (_) => List.filled(size, null));
      _currentPlayer = Player.x;
      _winner = null;
      _gameOver = false;
    });
  }

  void _onCellTap(int row, int col) {
    if (_gameOver || _board[row][col] != null) return;

    setState(() {
      _board[row][col] = _currentPlayer;
      _winner = _checkWinner();
      _gameOver = _winner != null || _isDraw();
      if (!_gameOver) {
        _currentPlayer = _currentPlayer == Player.x ? Player.o : Player.x;
      }
    });
  }

  Player? _checkWinner() {
    // Rows
    for (int r = 0; r < size; r++) {
      final first = _board[r][0];
      if (first != null &&
          first == _board[r][1] &&
          first == _board[r][2]) {
        return first;
      }
    }
    // Columns
    for (int c = 0; c < size; c++) {
      final first = _board[0][c];
      if (first != null &&
          first == _board[1][c] &&
          first == _board[2][c]) {
        return first;
      }
    }
    // Diagonals
    final d1 = _board[0][0];
    if (d1 != null && d1 == _board[1][1] && d1 == _board[2][2]) return d1;
    final d2 = _board[0][2];
    if (d2 != null && d2 == _board[1][1] && d2 == _board[2][0]) return d2;
    return null;
  }

  bool _isDraw() {
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        if (_board[r][c] == null) return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: const Text(
          'Tic Tac Toe',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!_gameOver)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      '${_currentPlayer == Player.x ? "X" : "O"}\'s turn',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                if (_winner != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      '${_winner == Player.x ? "X" : "O"} wins!',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                  ),
                if (_gameOver && _winner == null)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text(
                      'Draw!',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                  ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(size, (row) {
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(size, (col) {
                            return _BoardCell(
                              row: row,
                              col: col,
                              player: _board[row][col],
                              onTap: () => _onCellTap(row, col),
                            );
                          }),
                        );
                      }),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: _resetGame,
                  icon: const Icon(Icons.refresh),
                  label: const Text('New game'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BoardCell extends StatelessWidget {
  const _BoardCell({
    required this.row,
    required this.col,
    required this.player,
    required this.onTap,
  });

  final int row;
  final int col;
  final Player? player;
  final VoidCallback onTap;

  static const double cellSize = 96.0;
  static const double borderWidth = 2.0;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: cellSize,
          height: cellSize,
          decoration: BoxDecoration(
            border: Border(
              right: BorderSide(
                color: const Color(0xFFC8E6C9),
                width: col < 2 ? borderWidth : 0,
              ),
              bottom: BorderSide(
                color: const Color(0xFFC8E6C9),
                width: row < 2 ? borderWidth : 0,
              ),
            ),
          ),
          child: Center(
            child: player == null
                ? null
                : Text(
                    player == Player.x ? 'X' : 'O',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: player == Player.x
                          ? const Color(0xFF1B5E20)
                          : const Color(0xFFE65100),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
