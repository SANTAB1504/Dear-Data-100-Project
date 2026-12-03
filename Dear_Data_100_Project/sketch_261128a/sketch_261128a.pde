MoverSquare[] squares = new MoverSquare[50];
int count = 0;

void setup() {
  size(600, 600);
  addSquare(10, 300, 1); // starting square
}

void draw() {
  background(255);

  for (int i = 0; i < count; i++) {
    squares[i].update();
    squares[i].display();
  }
}

void mousePressed() {
  addSquare(mouseX, mouseY, 1);
}

void addSquare(float startX, float startY, float speedX) {
  if (count < squares.length) {
    squares[count] = new MoverSquare(startX, startY, speedX);
    count++;
  }
}

class MoverSquare {
  float x, y;
  float vel;
  int sz = 20;

  MoverSquare(float startX, float startY, float speedX) {
    x = startX;
    y = startY;
    vel = speedX;
  }

  void update() {
    x += vel;
  }

  void display() {
    square(x, y, sz);
  }
}
