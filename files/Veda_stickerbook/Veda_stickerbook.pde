Sticker[] stickers;        
int selected = -1;         
float zoom;                // shrinks the page to fit small screens
PFont titleFont, noteFont; // change the font names in setup() if you like

// where the grid of stickers sits (in page coordinates)
int gridX = 555, gridY = 150;
int pitch = 58;            // distance from one sticker to the next
int stickerSize = 50;

// All the data
String[] eventNames = { "Birthday", "Clubbing", "Coffee", "Dance", "Dinner", "Lounge",
                        "Lunch", "Revision", "Shopping", "Social", "Walk" };

String[] placeNames = { "Accommodation", "Café", "Central London", "Club", "Farringdon",
                        "Home", "Restaurant", "Store", "University" };
                        
color[] placeColors = { #E5575A, #F78FB3, #FF9F43, #FFD93D, #5DC96F,
                        #26B5A6, #3F8EF0, #5B5FC7, #A25FD6 };

String[] timeNames = { "Morning  5am - 12pm", "Midday  12pm - 5pm", "Evening  5pm - 9pm", "Night  9pm - 5am" };

color[] timeColors = { #FFF2A8, #BFE4FA, #FFD3B0, #D3C7F2 };

int[] happyLevels = { 1, 3, 5, 7, 9, 10 };

String[] happyWords = { "", "Unhappy", "", "A little happy", "", "Somewhat happy", "",
                        "Very happy", "", "Extremely happy", "Super duper happy" };

// ---------------------------------------------------------------- setup
void settings() {
  zoom = constrain((displayHeight - 120) / 1000.0, 0.5, 1.0);   // page is 1200 x 1000
  size(int(1200 * zoom), int(1000 * zoom));
}

void setup() {
  noLoop();
  strokeJoin(ROUND);
  titleFont = createFont("Georgia", 48);
  noteFont = createFont("Comic Sans MS", 15);

  // read the CSV and make one Sticker for each row
  Table table = loadTable("hangouts.csv", "header");
  stickers = new Sticker[table.getRowCount()];
  for (int i = 0; i < stickers.length; i++) {
    float x = gridX + (i % 10) * pitch + stickerSize / 2.0;   // column across
    float y = gridY + (i / 10) * pitch + stickerSize / 2.0;   // row down
    stickers[i] = new Sticker(table.getRow(i), x, y);
  }
}

void draw() {
  scale(zoom);
  drawPage(); // to draw the background paper
  drawKey(); // 
  drawGrid();
  drawInfoBox();
}

void drawPage() {
  background(255, 252, 244);

  stroke(140, 205, 245); // blue lines
  strokeWeight(2);
  for (int y = 100; y < 1000; y += 40) line(0, y, 1200, y);

  stroke(235, 60, 50); // red margin line
  line(70, 0, 70, 1000);

  noFill(); // pink border
  stroke(222, 100, 160);
  strokeWeight(14);
  rect(7, 7, 1186, 986);

  noStroke(); // title
  fill(214, 245, 238);
  rect(600, 25, 475, 55);
  fill(30);
  textFont(titleFont);
  textSize(48);
  textAlign(CENTER, CENTER);
  text("Veda's Stickerbook", 840, 50);

  fill(240, 205, 225); // subtitle
  rect(705, 75, 330, 25);
  fill(30);
  textFont(noteFont);
  textSize(16);
  text("Each sticker represents a data point !!", 870, 90);
}

// sticky notes that explain the stickers ie the key
void drawKey() {
  // title
  noStroke();
  fill(214, 236, 214);
  rect(40, 95, 390, 40);
  fill(0);
  star(62, 115, 5, 11, 5);
  textFont(noteFont);
  textSize(18);
  textAlign(LEFT, CENTER);
  text("The key to understanding data!", 82, 114);

  // sticky note that explains event and its shapes
  startNote(30, 150, 225, 265, -2, color(225, 225, 245), "Event in one word:");
  textSize(12);
  textAlign(LEFT, CENTER);
  for (int i = 0; i < eventNames.length; i++) {
    float rowY = 50 + i * 18;
    fill(170);
    stroke(40);
    strokeWeight(1);
    drawShape(eventNames[i], 30, rowY, 12);
    fill(40);
    noStroke();
    text(eventNames[i], 50, rowY);
  }
  popMatrix();

  // explains the time includes colours and timings
  startNote(35, 435, 225, 150, 2, color(214, 242, 238), "Time of day (when it started):");
  textSize(12);
  textAlign(LEFT, CENTER);
  for (int i = 0; i < timeNames.length; i++) {
    float rowY = 66 + i * 20;
    fill(timeColors[i]);
    stroke(40);
    strokeWeight(1);
    rect(14, rowY - 7, 16, 14);
    fill(40);
    noStroke();
    text(timeNames[i], 40, rowY);
  }
  popMatrix();

  // explains happiness from the hangout by line thickness
  startNote(28, 610, 225, 185, -2, color(234, 205, 184), "Happiness rating: (thickness of the outline)");
  textSize(12);
  textAlign(LEFT, CENTER);
  for (int i = 0; i < happyLevels.length; i++) {
    float rowY = 68 + i * 19;
    int level = happyLevels[i];
    stroke(40);
    strokeWeight(level * 0.6);
    line(14, rowY, 44, rowY);
    fill(40);
    noStroke();
    text(level + "/10  " + happyWords[level], 54, rowY);
  }
  popMatrix();

  // if i told someone or not, black for n and white for y
  startNote(38, 820, 225, 110, 1.5, color(222, 160, 172), "Did I tell someone about the hangout?");
  textSize(12);
  textAlign(LEFT, TOP);
  fill(40);
  text("Black outline - No\nWhite outline - Yes", 14, 62);
  popMatrix();

  // who was i with explained in dots
  startNote(285, 150, 220, 170, 2, color(236, 205, 220), "Who / Category of people: (No. of dots)");
  textSize(12);
  textAlign(LEFT, TOP);
  fill(40);
  text("5 dots - Building mate/s\n4 dots - Flatmate/s\n3 dots - Friend/s\n2 dots - Close friend/s\n1 dot - Best friend", 14, 66);
  popMatrix();

  // where the event was, colour inside of the shape
  startNote(280, 365, 225, 240, -1.5, color(240, 236, 200), "Where the event took place:");
  textSize(12);
  textAlign(LEFT, CENTER);
  for (int i = 0; i < placeNames.length; i++) {
    float rowY = 50 + i * 19;
    fill(placeColors[i]);
    stroke(40);
    strokeWeight(1);
    ellipse(22, rowY, 13, 13);
    fill(40);
    noStroke();
    text(placeNames[i], 40, rowY);
  }
  popMatrix();

  // how many people was i with, crosshatching 
  startNote(288, 625, 220, 160, 2, color(184, 219, 236), "Number of people present:");
  textSize(12);
  textAlign(LEFT, TOP);
  fill(40);
  text("Crosshatching shows number of people. Up to 10 people, the lines are vertical, after that they turn horizontal", 14, 50, 195, 100);
  popMatrix();
}

// the main grid and stickers 
void drawGrid() {
  int frame = 9 * pitch + stickerSize + 40;
  noStroke();
  fill(240, 206, 90);
  rect(gridX - 20, gridY - 20, frame, frame);
  fill(255);
  rect(gridX - 10, gridY - 10, frame - 19, frame - 19);

  for (int i = 0; i < stickers.length; i++) {
    stickers[i].display(i == selected);
  }

  fill(222, 100, 160); // pink star
  star(535, 135, 14, 32, 5);

  fill(229, 143, 39); // sun
  star(1147, 135, 24, 40, 12);
  fill(240, 160, 50);
  ellipse(1147, 135, 48, 48);

}

// box that shows information when a sticker is clicked
void drawInfoBox() {
  noStroke();
  fill(236, 203, 218);
  rect(535, 760, 612, 215);
  fill(255);
  rect(553, 778, 576, 179, 24);

  fill(0);
  star(575, 800, 5, 11, 5);
  textFont(noteFont);
  textSize(17);
  textAlign(LEFT, CENTER);
  text("Event information", 592, 799);

  textSize(13);
  textLeading(16);
  textAlign(LEFT, TOP);
  if (selected == -1) {
    text("Click a sticker, or press an arrow key, to see its details here.", 571, 828, 540, 100);
  } else {
    text(stickers[selected].details(), 571, 825, 540, 125);
    textAlign(RIGHT, CENTER);
    text(stickers[selected].date, 1110, 799);
  }

  fill(222, 100, 160);
  star(1105, 935, 8, 20, 5);
}

// interaction bit - mouse and keys
void mousePressed() {
  for (int i = 0; i < stickers.length; i++) {
    if (stickers[i].contains(mouseX / zoom, mouseY / zoom)) {
      selected = i;
    }
  }
  redraw();
}

void keyPressed() {
  if (key != CODED) return;
  if (selected == -1) selected = 0;
  else if (keyCode == RIGHT) selected += 1;
  else if (keyCode == LEFT)  selected -= 1;
  else if (keyCode == DOWN)  selected += 10;
  else if (keyCode == UP)    selected -= 10;
  selected = constrain(selected, 0, stickers.length - 1);
  redraw();
}

// small helpers

// shapes for each event to put on the sticky note
void drawShape(String event, float cx, float cy, float s) {
  float h = s / 2;
  switch (event) {
    case "Birthday": triangle(cx - h, cy - h, cx + h, cy - h, cx, cy + h); break;   // upside down triangle
    case "Clubbing": triangle(cx - h, cy + h, cx + h, cy + h, cx, cy - h); break;   // triangle
    case "Coffee":   rect(cx - h, cy - h, s, s); break;                              // square
    case "Dance":    rect(cx - h, cy - h, s, s, s * 0.3); break;                     // rounded square
    case "Dinner":   arc(cx, cy - h / 2, s, s, 0, PI, CHORD); break;                 // semi circle, dome down
    case "Lounge":   star(cx, cy, s * 0.22, s * 0.55, 5); break;                     // star
    case "Lunch":    arc(cx, cy + h / 2, s, s, PI, TWO_PI, CHORD); break;            // semi circle, dome up
    case "Revision": rect(cx - s * 0.3, cy - h, s * 0.6, s); break;                  // rectangle
    case "Shopping": quad(cx, cy - h, cx + h, cy, cx, cy + h, cx - h, cy); break;    // diamond
    case "Social":   ellipse(cx, cy, s, s * 0.65); break;                            // oval
    case "Walk":     ellipse(cx, cy, s, s); break;                                   // circle
  }
}

// a star - got help online for this
void star(float cx, float cy, float inner, float outer, int points) {
  beginShape();
  for (int i = 0; i < points * 2; i++) {
    float r = (i % 2 == 0) ? outer : inner;
    float angle = -HALF_PI + i * PI / points;
    vertex(cx + cos(angle) * r, cy + sin(angle) * r);
  }
  endShape(CLOSE);
}

// sticky notes method, with the colour tilt and size included
void startNote(float x, float y, float w, float h, float angle, color c, String title) {
  pushMatrix();
  translate(x, y);
  rotate(radians(angle));
  noStroke();
  fill(0, 35);
  rect(4, 4, w, h); // shadow
  fill(c);
  rect(0, 0, w, h); // paper
  if (title.length() > 0) {
    fill(60);
    star(16, 18, 4, 9, 5);
    fill(30);
    textFont(noteFont);
    textSize(14);
    textAlign(LEFT, TOP);
    text(title, 30, 8, w - 38, 54);
  }
}

// colour for time
color timeColor(int hour) {
  if (hour >= 5 && hour < 12) return timeColors[0];
  if (hour >= 12 && hour < 17) return timeColors[1];
  if (hour >= 17 && hour < 21) return timeColors[2];
  return timeColors[3];
}

// "10pm - 2am" -> 22     "12am - 3am" -> 0     "5pm" -> 17 - had ai to help with this
int startHour(String when) {
  String start = split(when, "-")[0].trim();
  int hour = int(start.replace("am", "").replace("pm", "").trim()) % 12;
  if (start.contains("pm")) hour += 12;
  return hour;
}

// dots for each friend
int dotCount(String friend) {
  if (friend.equals("Building mate")) return 5;
  if (friend.equals("Flatmate")) return 4;
  if (friend.equals("Friend")) return 3;
  if (friend.equals("Close friend")) return 2;
  return 1; // Best friend
}

// position of a name in a list (-1 if it isn't there)
int find(String[] list, String name) {
  for (int i = 0; i < list.length; i++) {
    if (list[i].equals(name)) return i;
  }
  return -1;
}
