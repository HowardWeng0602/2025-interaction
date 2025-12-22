int playerDice = 1;
int computerDice = 1;

float pRX = 0, pRY = 0;
float cRX = 0, cRY = 0;

boolean rolling = false;
int rollStart;

Button rollButton;

void setup() {
  size(600, 420, P3D);
  textAlign(CENTER, CENTER);
  textSize(22);
  rollButton = new Button("Button", width/2, height-60, 160, 50);
}

void draw() {
  background(230);
  lights();

  text("正確六面 3D 骰子（穩定版）", width/2, 30);

  if (rolling) {
    pRX += 0.4;
    pRY += 0.3;
    cRX += 0.35;
    cRY += 0.45;

    if (millis() - rollStart > 1000) {
      rolling = false;

      playerDice = int(random(1, 7));
      computerDice = int(random(1, 7));

      setDiceRotation(playerDice, true);
      setDiceRotation(computerDice, false);
    }
  }

  // 玩家骰子
  pushMatrix();
  translate(180, 220);
  rotateX(pRX);
  rotateY(pRY);
  drawDice();
  popMatrix();

  // 電腦骰子
  pushMatrix();
  translate(420, 220);
  rotateX(cRX);
  rotateY(cRY);
  drawDice();
  popMatrix();

  if (!rolling) {
    textSize(18);
    text("玩家點數：" + playerDice, 180, 330);
    text("電腦點數：" + computerDice, 420, 330);

    textSize(26);
    text(
      playerDice > computerDice ? "玩家勝利！" :
      playerDice < computerDice ? "電腦勝利！" : "平手！",
      width/2, height-100
    );
  }

  rollButton.display();
}

void mousePressed() {
  if (rollButton.isMouseOver() && !rolling) {
    rolling = true;
    rollStart = millis();
  }
}

/* ===== 點數 → 正確姿態 ===== */

void setDiceRotation(int v, boolean player) {
  float rx = 0, ry = 0;

  switch (v) {
    case 1: rx = 0; ry = 0; break;                 // 前
    case 2: rx = 0; ry = HALF_PI; break;           // 左
    case 3: rx = -HALF_PI; ry = 0; break;          // 上
    case 4: rx = HALF_PI; ry = 0; break;           // 下
    case 5: rx = 0; ry = -HALF_PI; break;          // 右
    case 6: rx = PI; ry = 0; break;                // 後
  }

  if (player) {
    pRX = rx;
    pRY = ry;
  } else {
    cRX = rx;
    cRY = ry;
  }
}

/* ===== 六面骰子模型 ===== */

void drawDice() {
  float s = 80;
  fill(255);
  stroke(0);
  box(s);

  face(0, 0,  s/2+1,  0, 0, 1);   // 前
  face(0, 0, -s/2-1,  0, PI, 6);  // 後
  face(-s/2-1, 0, 0, 0, HALF_PI, 2); // 左
  face( s/2+1, 0, 0, 0, -HALF_PI, 5); // 右
  face(0, -s/2-1, 0, -HALF_PI, 0, 3); // 上
  face(0,  s/2+1, 0, HALF_PI, 0, 4);  // 下
}

void face(float x, float y, float z, float rx, float ry, int v) {
  pushMatrix();
  translate(x, y, z);
  rotateX(rx);
  rotateY(ry);
  drawDots(v);
  popMatrix();
}

void drawDots(int v) {
  fill(0);
  noStroke();
  float p = 18;

  if (v == 1) dot(0, 0);
  if (v == 2) { dot(-p, -p); dot(p, p); }
  if (v == 3) { dot(-p, -p); dot(0, 0); dot(p, p); }
  if (v == 4) { dot(-p, -p); dot(p, -p); dot(-p, p); dot(p, p); }
  if (v == 5) { dot(-p, -p); dot(p, -p); dot(0, 0); dot(-p, p); dot(p, p); }
  if (v == 6) {
    dot(-p, -p); dot(0, -p); dot(p, -p);
    dot(-p, p);  dot(0, p);  dot(p, p);
  }
}

void dot(float x, float y) {
  pushMatrix();
  translate(x, y);
  sphere(6);
  popMatrix();
}

/* ===== 按鈕 ===== */

class Button {
  String label;
  float x, y, w, h;

  Button(String l, float x, float y, float w, float h) {
    label = l; this.x=x; this.y=y; this.w=w; this.h=h;
  }

  void display() {
    fill(0, 0, 0, 70);
    rectMode(CENTER);
    rect(x+4, y+4, w, h, 14);
    fill(200, 0, 0);
    rect(x, y, w, h, 14);
    fill(255);
    textSize(20);
    text(label, x, y);
  }

  boolean isMouseOver() {
    return mouseX > x-w/2 && mouseX < x+w/2 &&
           mouseY > y-h/2 && mouseY < y+h/2;
  }
}
