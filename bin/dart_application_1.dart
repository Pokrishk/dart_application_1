import 'package:dart_application_1/dart_application_1.dart' as dart_application_1;
import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    int size = readBoardSize();
    List<List<String>> board = List.generate(size, (_) => List.filled(size, '.'));
    bool vsBot = chooseMode();
    String playerX = 'X';
    String playerO = 'O';
    Random rng = Random();
    String current = rng.nextBool() ? playerX : playerO;
    print('Первый ход: ${current == 'X' ? 'крестики (X)' : 'нолики (O)'}');
    printBoard(board);
    bool finished = false;

    while (!finished) {
      if (vsBot && current == playerO) {
        print('Ход бота (${current})...');
        botMove(board, current);
      } else {
        print('Ход игрока $current. Введите ход в формате "row col" (например: 2 3):');
        bool ok = playerMove(board, current);
        if (!ok) {
          print('Ввод завершён. Выход.');
          return;
        }
      }

      printBoard(board);

      if (checkWin(board, current)) {
        print('Победили ${current == playerX ? 'крестики (X)' : 'нолики (O)'}!');
        finished = true;
      } else (isDraw(board)) {
        print('Ничья!');
        finished = true;
      };
    }

    print('Сыграть ещё раз? (y/n):');
    String? ans = stdin.readLineSync();
    if (ans == null || ans.trim().toLowerCase() != 'y') {
      print('Спасибо за игру!');
      break;
    }
  }
}

int readBoardSize() {
  while (true) {
    stdout.write('Введите размер игрового поля (3-9): ');
    String? s = stdin.readLineSync();
    if (s == null) exit(0);
    int? v = int.tryParse(s.trim());
    if (v == null || v < 3 || v > 9) {
      print('Ошибка: введите число от 3 до 9.');
      continue;
    }
    return v;
  }
}

bool chooseMode() {
  while (true) {
    stdout.write('Выберите режим: 1 - с другом, 2 - с ботом : ');
    String? s = stdin.readLineSync();
    if (s == null) exit(0);
    s = s.trim();
    if (s == '1') return false;
    if (s == '2') return true;
    print('Ошибка: введите 1 или 2.');
  }
}

void printBoard(List<List<String>> board) {
  int n = board.length;
  stdout.write('  ');
  for (int c = 1; c <= n; c++) stdout.write(c);
  stdout.writeln();
  for (int r = 0; r < n; r++) {
    stdout.write('${r + 1} ');
    for (int c = 0; c < n; c++) {
      stdout.write(board[r][c]);
      if (c != n - 1) stdout.write(' ');
    }
    stdout.writeln();
  }
}

bool playerMove(List<List<String>> board, String player) {
  int n = board.length;
  while (true) {
    String? line = stdin.readLineSync();
    if (line == null) return false;
    List<String> parts = line.trim().split(RegExp(r'\s+'));
    if (parts.length < 2) {
      print('Ошибка: нужно два числа.');
      continue;
    }
    int? r = int.tryParse(parts[0]);
    int? c = int.tryParse(parts[1]);
    if (r == null || c == null || r < 1 || r > n || c < 1 || c > n) {
      print('Ошибка: некорректные координаты.');
      continue;
    }
    if (board[r - 1][c - 1] != '.') {
      print('Ошибка: ячейка занята.');
      continue;
    }
    board[r - 1][c - 1] = player;
    return true;
  }
}

bool checkWin(List<List<String>> board, String player) {
  int n = board.length;
  int winLen = 3;

  for (int r = 0; r < n; r++) {
    for (int c = 0; c <= n - winLen; c++) {
      if (List.generate(winLen, (k) => board[r][c + k]).every((v) => v == player)) return true;
    }
  }
  for (int c = 0; c < n; c++) {
    for (int r = 0; r <= n - winLen; r++) {
      if (List.generate(winLen, (k) => board[r + k][c]).every((v) => v == player)) return true;
    }
  }
  for (int r = 0; r <= n - winLen; r++) {
    for (int c = 0; c <= n - winLen; c++) {
      if (List.generate(winLen, (k) => board[r + k][c + k]).every((v) => v == player)) return true;
    }
  }
  for (int r = 0; r <= n - winLen; r++) {
    for (int c = winLen - 1; c < n; c++) {
      if (List.generate(winLen, (k) => board[r + k][c - k]).every((v) => v == player)) return true;
    }
  }
  return false;
}

bool isDraw(List<List<String>> board) {
  for (var row in board) {
    if (row.contains('.')) return false;
  }
  return true;
}


void botMove(List<List<String>> board, String bot) {
  int n = board.length;
  List<Point<int>> empties = [];
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] == '.') empties.add(Point(r, c));
    }
  }
  if (empties.isEmpty) return;
  final rng = Random();
  Point<int> pick = empties[rng.nextInt(empties.length)];
  board[pick.x][pick.y] = bot;
}
