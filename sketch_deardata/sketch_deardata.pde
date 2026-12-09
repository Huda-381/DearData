Table data;

ArrayList<DataItem> items = new ArrayList<DataItem>();

void setup() {
  size(600, 600);

  data = loadTable("mydata.csv", "header");

  if (data == null) {
    println("CSV not found!");
    return;
  }

  println("CSV loaded!");

  int count = 0;

  for (int i = 0; i < data.getRowCount(); i++) {

    String hex = data.getString(i, "Hex");

    if (hex == null) {
      continue;
    }

    hex = hex.trim();

    if (hex.length() != 7) {
      continue;
    }

    String objectName = data.getString(i, "Object");
    items.add(new DataItem(hex, count, objectName));

    count++;

    if (count == 100) {
      break;
    }
  }

  println("Number of objects: " + items.size());
}

void draw() {
  background(0);

  for (DataItem item : items) {
    item.display();
  }
}

class DataItem {
  float x, y;
  int c;
  String name;

  DataItem(String hex, int index, String objectName) {
    name = objectName;

    c = 0xFF000000 | unhex(hex.substring(1));

    x = 45 + (index % 10) * 56;
    y = 45 + (index / 10) * 56;
  }

  void display() {
    fill(c);

    if (dist(mouseX, mouseY, x, y) < 20) {
      stroke(255);
      strokeWeight(3);
      textAlign(CENTER);
      text(name, x, y - 25);
    } else {
      noStroke();
    }

    ellipse(x, y, 35, 35);
  }
}
