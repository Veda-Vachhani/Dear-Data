class Sticker {
  String date;
  String event;
  String description;
  String who;
  String when;
  String place;
  String told;
  int people;
  int happiness;
  float x;
  float y;

  Sticker(TableRow row, float x, float y) {
    date = row.getString("date");
    event = row.getString("event");
    description = row.getString("description");
    who = row.getString("who");
    when = row.getString("when");
    place = row.getString("place");
    told = row.getString("told");
    people = int(row.getString("people"));
    happiness = int(row.getString("happiness"));
    this.x = x;
    this.y = y;
  }

  void display(boolean selected) {
    pushStyle();

    float half = stickerSize / 2.0;
    noStroke();
    fill(timeColor(startHour(when)));
    rect(x - half, y - half, stickerSize, stickerSize);

    stroke(222, 100, 160, 115);
    strokeWeight(1);
    int verticalLines = min(people, 10);
    for (int i = 0; i < verticalLines; i++) {
      float lineX = x - half + (i + 1) * stickerSize / (verticalLines + 1.0);
      line(lineX, y - half + 3, lineX, y + half - 3);
    }

    int horizontalLines = max(0, people - 10);
    for (int i = 0; i < horizontalLines; i++) {
      float lineY = y - half + (i + 1) * stickerSize / (horizontalLines + 1.0);
      line(x - half + 3, lineY, x + half - 3, lineY);
    }

    int placeIndex = find(placeNames, place);
    color stickerColor = placeIndex >= 0 ? placeColors[placeIndex] : color(180);
    color outlineColor = told.equalsIgnoreCase("Yes") ? color(255) : color(35);
    fill(stickerColor);
    stroke(outlineColor);
    strokeWeight(map(happiness, 1, 10, 0.7, 3.8));
    drawShape(event, x, y, 29);

    int dots = groupDotCount(who);
    noStroke();
    fill(45);
    float dotSpacing = 6;
    float firstDotX = x - (dots - 1) * dotSpacing / 2.0;
    for (int i = 0; i < dots; i++) {
      ellipse(firstDotX + i * dotSpacing, y + half - 4, 3, 3);
    }

    if (selected) {
      noFill();
      stroke(222, 100, 160);
      strokeWeight(2);
      rect(x - half + 1, y - half + 1, stickerSize - 2, stickerSize - 2);
    }

    popStyle();
  }

  String details() {
    return "Event: " + event
      + "\nDescription: " + description
      + "\nWho: " + who
      + "\nWhat time: " + when
      + "\nWhere: " + place
      + "\nHow many people: " + people
      + "\nRating: " + happiness + "/10"
      + "\nDid I tell someone about the hangout: " + told;
  }

  boolean contains(float mouseX, float mouseY) {
    float half = stickerSize / 2.0;
    return mouseX >= x - half && mouseX <= x + half
      && mouseY >= y - half && mouseY <= y + half;
  }

  int groupDotCount(String group) {
    String normalized = group.trim();
    if (normalized.equalsIgnoreCase("Building mates")) normalized = "Building mate";
    else if (normalized.equalsIgnoreCase("Flatmates")) normalized = "Flatmate";
    else if (normalized.equalsIgnoreCase("Friends")) normalized = "Friend";
    else if (normalized.equalsIgnoreCase("Close friends")) normalized = "Close friend";
    else if (normalized.equalsIgnoreCase("Best friends")) normalized = "Best friend";
    return dotCount(normalized);
  }
}