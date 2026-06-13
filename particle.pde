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

// class Wand {
//   ArrayList<Particle> particles = new ArrayList<Particle>();
//   PVector position = new PVector(0, 0);
//   float noOfParticles;

//   void createParticles() {
//     noOfParticles = int(random(50, 100));
//     for(int i = 0; i < noOfParticles; i += 1) {
//       float posY = randomGaussian()*30;
//       float posX = randomGaussian()*20;

//       PVector randPos = new PVector(this.position.x+posX, this.position.y + posY);

//       particles.add(new Particle(randPos));
//     }
//   }

//   void destroyParticles() {
//     for(int i=0; i<noOfParticles; i+=1) {
//       if(particles.get(i).lifespan <= 0) {
//         particles.remove(i);
//         noOfParticles -= 1;
//       }
//     }
//   }


//   void draw() {
//     fill(color(0, 0, 0));
//     rect(position.x, position.y, 5, 30);
//     fill(color(255, 255, 255));
//     rect(position.x, position.y, 5, 5);
//     if(wand.particles.size() != 0) {
//       for(Particle particle : particles) {
//         particle.draw();
//       }
//     }
//   }
// }

// void mousePressed() {
//   if(wand.noOfParticles == 0) {
//     wand.createParticles();
//   }
// }

// Wand wand;

// void setup() {
//   size(300, 300);
//   wand = new Wand();
// }

// void draw() {
//   background(255);
//   wand.draw();
//   wand.position = new PVector(mouseX, mouseY-30);
//   if(wand.noOfParticles != 0) {
//     wand.destroyParticles();
//   }
// }

