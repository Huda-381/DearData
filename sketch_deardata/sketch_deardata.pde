void setup() {
  size(600, 600);
  background(255);
  noStroke();

  Table table = loadTable("mydata copy.csv", "header");

  int i = 0;
  for (TableRow row : table.rows()) {
    String hex = row.getString("hex");
    color c = unhex("FF" + hex.substring(1));
    fill(c);

    float x = (i % 10) * 60 + 30;
    float y = (i / 10) * 60 + 30;
    ellipse(x, y, 50, 50);

    i++;
  }
}
