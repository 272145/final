int[] board = new int[9];
int currentPlayer = 1;
int p1Score = 0;
int p2Score = 0;
int ties = 0;
boolean gameOver = false;
String message = "";
int winner = 0;
int[] winLine = {-1, -1, -1};

float boardX = 150;
float boardY = 130;
float cellSize = 130;



void setup() {
  size(700, 580);
  textAlign(CENTER, CENTER);
  resetBoard();
}

void draw() {
  drawBackground();
  drawTitle();
  drawScores();
  drawGrid();
  drawMarks();

  

}

void drawBackground() {
  background(255, 245, 210);

  fill(255, 200, 100, 60);
  noStroke();
  ellipse(80, 80, 120, 120);
  ellipse(620, 480, 90, 90);
  ellipse(650, 100, 60, 60);
  ellipse(50, 460, 70, 70);
}

void drawTitle() {
 
  fill(80, 40, 160);
  textSize(40);


  stroke(80, 40, 160);
  strokeWeight(3);
  line(80, 78, 620, 78);
  noStroke();
}

void drawScores() {
  fill(220, 80, 80);
  textSize(17);
  text("Player 1 (X): " + p1Score, 175, 105);

  fill(100, 100, 100);
  text("Ties: " + ties, width / 2, 105);

  fill(60, 140, 220);
  text("Player 2 (O): " + p2Score, 525, 105);
}

void drawGrid() {
  stroke(80, 40, 160);
  strokeWeight(7);
  strokeCap(ROUND);

  line(boardX + cellSize,boardY,boardX + cellSize,boardY + cellSize * 3);
  line(boardX + cellSize * 2, boardY,boardX + cellSize * 2, boardY + cellSize * 3);
  line(boardX,boardY + cellSize,boardX + cellSize * 3, boardY + cellSize);
  line(boardX,boardY + cellSize * 2, boardX + cellSize * 3, boardY + cellSize * 2);

  noStroke();
}

void drawMarks() {
  for (int i = 0; i < 9; i++) {
    int col = i % 3;
    int row = i / 3;
    float cx = boardX + col * cellSize + cellSize / 2;
    float cy = boardY + row * cellSize + cellSize / 2;

    if (board[i] == 1) drawX(cx, cy);
    if (board[i] == 2) drawO(cx, cy);
  }
}

void drawX(float cx, float cy) {
  stroke(220, 60, 60);
  strokeWeight(12);
  strokeCap(ROUND);
  float r = 38;
  line(cx - r, cy - r, cx + r, cy + r);
  line(cx + r, cy - r, cx - r, cy + r);
  noStroke();
}

void drawO(float cx, float cy) {
  noFill();
  stroke(60, 140, 220);
  strokeWeight(12);
  ellipse(cx, cy, 82, 82);
  noStroke();
}





void mousePressed() {
  if (gameOver) {
    resetBoard();
    return;
  }

  float mx = mouseX - boardX;
  float my = mouseY - boardY;

  if (mx < 0 || my < 0 || mx > cellSize * 3 || my > cellSize * 3) return;

  int col = (int)(mx / cellSize);
  int row = (int)(my / cellSize);
  int idx = row * 3 + col;

  if (board[idx] != 0) return;

  board[idx] = currentPlayer;

  int w = checkWinner();
  if (w != 0) {
    winner = w;
    gameOver = true;
    message = "Player " + w + " wins! Woohoo!";
    if (w == 1) p1Score++;
    else p2Score++;
  } else if (isBoardFull()) {
    winner = 0;
    gameOver = true;
    message = "It's a tie! Good game!";
    ties++;
  } else {
    currentPlayer = (currentPlayer == 1) ? 2 : 1;
  }
}



boolean isBoardFull() {
  for (int i = 0; i < 9; i++) {
    if (board[i] == 0) return false;
  }
  return true;
}
