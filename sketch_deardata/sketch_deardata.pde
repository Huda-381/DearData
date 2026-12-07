Table data;

void setup() {
  size(600, 600);
  background(0);

  data = loadTable("mydata.csv", "header");

  if (data == null) {
    println("CSV not found!");
    return;
  }

  println("CSV loaded!");
  int count = 0;
  for (int i = 0; i < data.getRowCount(); i++) {

    String hex = data.getString(i, "Hex");

    if (hex == null || hex.length() != 7) {
      continue;
    }

    int c = 0xFF000000 | unhex(hex.substring(1));

    int x = 60 + (count % 7) * 75;
    int y = 60 + (count / 7) * 75;

    fill(c);
    noStroke();

    ellipse(x, y, 45, 45);
    count++;
  }
}
