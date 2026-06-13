class Mountain {
  Mountain() {}

  float xoff = 0.0;
  float yoff = 0.0;

  float xscale = 0.01;
  float yincrement = 0.02;

  void draw() {
    fill(color(125, 125, 125));

    stroke(255, 255, 255);
    beginShape();
    float xoff = 0;
    for (float x = 0; x <= width; x += 5) {
      float seed = x * xscale + yoff;
      float y = map(noise(seed), 0, 1, height-100, height/1.7);
      vertex(x, y); 
    }
    vertex(width, height);
    vertex(0, height);
    endShape(CLOSE);

    yoff += yincrement;
  }
}
