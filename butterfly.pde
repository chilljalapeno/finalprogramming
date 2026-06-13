class BezierCurve {
	PVector startPoint;
	PVector controlPoint1;
	PVector controlPoint2;
	PVector endPoint;
	int pointSize = 7;

	BezierCurve(PVector startPoint, PVector controlPoint1, PVector controlPoint2, PVector endPoint) {
		this.startPoint = startPoint;
		this.controlPoint1 = controlPoint1;
		this.controlPoint2 = controlPoint2;
		this.endPoint = endPoint;
	}

	void drawDebug() {
		fill(color(255, 0, 0));
		circle(startPoint.x, startPoint.y, pointSize);
		circle(controlPoint1.x, controlPoint1.y, pointSize);
		circle(controlPoint2.x, controlPoint2.y, pointSize);
		circle(endPoint.x, endPoint.y, pointSize);
		fill(color(255, 255, 255));
	}

	void draw() {
		stroke(0, 0, 0);	
		bezier(startPoint.x, startPoint.y, controlPoint1.x, controlPoint1.y, controlPoint2.x, controlPoint2.y, endPoint.x, endPoint.y);
		if(isDebugMode) {
			noStroke();
			drawDebug();
		} 
	}

	void update() {}

	void move(PVector inc) {
		this.startPoint.add(inc);
		this.controlPoint1.add(inc);
		this.controlPoint2.add(inc);
		this.endPoint.add(inc);
	}
}

class Butterfly {
	ArrayList<Particle> particles = new ArrayList<Particle>();
	PVector position;
	PVector velocity;
	PVector acceleration;

	int noOfParticles = 0;
	int hitboxSize = 30;
	
	BezierCurve[] bezierCurves = new BezierCurve[4];

	Butterfly(PVector position, PVector velocity) {
		this.position = position;
		this.velocity = velocity;
		bezierCurves[0] = new BezierCurve(new PVector(position.x + hitboxSize / 2, position.y), new PVector(position.x, position.y - hitboxSize / 4), new PVector(position.x, position.y + hitboxSize / 2), new PVector(position.x + hitboxSize / 2, position.y + hitboxSize / 2));
		bezierCurves[1] = new BezierCurve(new PVector(position.x + hitboxSize / 2, position.y + hitboxSize / 2), new PVector(position.x, position.y + hitboxSize / 4), new PVector(position.x, position.y + hitboxSize), new PVector(position.x + hitboxSize / 2, position.y + hitboxSize));
		bezierCurves[2] = new BezierCurve(new PVector(position.x + hitboxSize / 2, position.y), new PVector(position.x + hitboxSize, position.y - hitboxSize / 4), new PVector(position.x + hitboxSize, position.y + hitboxSize / 2), new PVector(position.x + hitboxSize / 2, position.y + hitboxSize / 2));
		bezierCurves[3] = new BezierCurve(new PVector(position.x + hitboxSize / 2, position.y + hitboxSize / 2), new PVector(position.x + hitboxSize, position.y + hitboxSize / 4), new PVector(position.x + hitboxSize, position.y + hitboxSize), new PVector(position.x + hitboxSize / 2, position.y + hitboxSize));
	}
	
	void draw() {
		if(isDebugMode) {
			noFill();
			stroke(color(255, 0, 0));
			rect(position.x, position.y, hitboxSize, hitboxSize);
			fill(color(255, 255, 255));
		}
		for(BezierCurve curve : bezierCurves) {
			curve.draw();
		}
		stroke(0, 0, 0);
		strokeWeight(2);
		ellipse(position.x + hitboxSize / 2, position.y + hitboxSize / 2, hitboxSize/4, hitboxSize);
		strokeWeight(1);
		
		for(Particle particle : particles) {
			particle.draw();
		}
	}

	void update() {
		draw();
		for(BezierCurve curve : bezierCurves) {
			curve.update();
		}
		move();
		if(noOfParticles != 0) {
			this.destroyParticles();
		}
	}
	
	void move() {
		this.position.add(velocity);
		for(BezierCurve curve : bezierCurves) {
			curve.move(velocity);
		}
	}

	// Particles from the butterflies
	void isPressed() {
		boolean isMouseInside = mouseX >= this.position.x
		&& mouseX <= this.position.x + this.hitboxSize
		&& mouseY >= this.position.y
		&& mouseY <= this.position.y + hitboxSize;

		if(isMouseInside) {
			if(this.noOfParticles == 0) {
				this.createParticles();				
			}
		}
	}

  void createParticles() {
    noOfParticles = int(random(50, 100));
    for(int i = 0; i < noOfParticles; i += 1) {
      float posY = randomGaussian()*30;
      float posX = randomGaussian()*20;

      PVector randPos = new PVector(this.position.x+posX, this.position.y + posY);

      particles.add(new Particle(randPos));
    }
  }

  void destroyParticles() {
    for(int i=0; i<noOfParticles; i+=1) {
      if(particles.get(i).lifespan <= 0) {
        particles.remove(i);
        noOfParticles -= 1;
      }
    }
  }
}
