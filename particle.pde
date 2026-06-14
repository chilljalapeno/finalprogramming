class Particle {
  float lifespan;
  color colour;
  PVector position;
  PVector velocity = new PVector(random(-0.2, 0.2), random(0.1, 0.5));
  float startTime;

  Particle(PVector position) {
    lifespan = random(100, 200);
    float r = random(0, 255);
    float g = random(0, 255);
    float b = random(0, 255);
    colour = color(r,g,b);
    startTime = millis();
    this.position = position;
  }

  void update() {
    if(millis() - startTime > 10) {
      lifespan -= 1;
    }
    position.add(velocity);
  }

  void draw() {
    fill(colour);
    noStroke();
    rect(position.x, position.y, 3, 3);
    stroke(0);
    update();
  }
}
