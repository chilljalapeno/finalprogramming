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
		fill(color(255, 255, 255));
		bezier(startPoint.x, startPoint.y, controlPoint1.x, controlPoint1.y, controlPoint2.x, controlPoint2.y, endPoint.x, endPoint.y);
		if(isDebugMode) {
			noStroke();
			drawDebug();
		} 
		fill(color(255, 255, 255));
	}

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
	PVector acceleration = new PVector(0, 0);

	float maxForce = 0.03;
	float maxSpeed = 2;

	int noOfParticles = 0;
	int hitboxSize = 30;
	
	BezierCurve[] bezierCurves = new BezierCurve[4];

	Butterfly(PVector position) {
		this.position = position;
		this.velocity = new PVector(random(-0.3, 0.3), random(-0.2, 0.2));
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
		ellipse(position.x + hitboxSize / 2, position.y + hitboxSize / 2, hitboxSize / 4, hitboxSize);
		strokeWeight(1);
		
		for(Particle particle : particles) {
			particle.draw();
		}
	}

	void update(ArrayList<Butterfly> butterflies) {
		draw();
		flock(butterflies);
		move();
		border();
		if(noOfParticles != 0) {
			this.destroyParticles();
		}
	}
	
	void move() {
		this.velocity.add(acceleration);
		this.velocity.limit(maxSpeed);

		this.position.add(velocity);
		for(BezierCurve curve : bezierCurves) {
			curve.move(velocity);
		}

		acceleration.mult(0);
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
  // ----------------------------------------------------------------------------------

	// Flocking
  // ----------------------------------------------------------------------------------
	PVector separate(ArrayList<Butterfly> butterflies) {
    float separation = 30;
    PVector steer = new PVector(0, 0, 0);
    int count = 0;
    for (Butterfly other : butterflies) {
      float dist = PVector.dist(position, other.position);

  		boolean intervalCheck = dist > 0 && dist < separation;
      if (intervalCheck) {
        PVector diff = PVector.sub(position, other.position);
        diff.normalize();
        diff.div(dist);
        steer.add(diff);
        count++;
      }
    }
    if (count > 0) {
      steer.div((float)count);
    }

    if (steer.mag() > 0) {
      steer.normalize();
      steer.mult(maxSpeed);
      steer.sub(velocity);
      steer.limit(maxForce);
    }
    return steer;
  }

  PVector align(ArrayList<Butterfly> butterflies) {
    float neighbordist = 50;
    PVector sum = new PVector(0, 0);
    int count = 0;
    for (Butterfly other : butterflies) {
      float dist = PVector.dist(position, other.position);
			boolean intervalCheck = dist > 0 && dist < neighbordist;
      if (intervalCheck) {
        sum.add(other.velocity);
        count++;
      }
    }
    if (count > 0) {
      sum.div((float)count);
      sum.normalize();
      sum.mult(maxSpeed);
      PVector steer = PVector.sub(sum, velocity);
      steer.limit(maxForce);
      return steer;
    } 
    else {
      return new PVector(0, 0);
    }
  }

  PVector cohesion(ArrayList<Butterfly> butterflies) {
    float neighbordist = 50;
    PVector sum = new PVector(0, 0);
    int count = 0;
    for (Butterfly other : butterflies) {
      float dist = PVector.dist(position, other.position);
      boolean intervalCheck = dist > 0 && dist < neighbordist;
      if (intervalCheck) {
        sum.add(other.position); 
        count++;
      }
    }
    if (count > 0) {
      sum.div(count);
      return seek(sum);  
    } 
    else {
      return new PVector(0, 0);
    }
  }
    	
  void applyForce(PVector force) {
  	acceleration.add(force);
  }

  PVector seek(PVector target) {
    PVector desired = PVector.sub(target, position);
    desired.normalize();
    desired.mult(maxSpeed);

    PVector steer = PVector.sub(desired, velocity);
    steer.limit(maxForce);  
    return steer;
  }

  void border() {
    if (position.x < hitboxSize/2 && velocity.x < 0) {
      velocity.x = -velocity.x;
    }
    if (position.y < hitboxSize/2 && velocity.y < 0) {
      velocity.y = -velocity.y;
    }
    if (position.x > width-hitboxSize/2 && velocity.x > 0) {
      velocity.x = -velocity.x;
    }
    if (position.y > height-hitboxSize/2 && velocity.y > 0) {
      velocity.y = -velocity.y;
    }
  }

  void flock(ArrayList<Butterfly> butterflies) {
  	PVector sep = separate(butterflies);
  	PVector ali = align(butterflies);
  	PVector coh = cohesion(butterflies);

  	sep.mult(2);
  	ali.mult(1.15);
  	coh.mult(0.9);

  	applyForce(sep);
  	applyForce(ali);
  	applyForce(coh);
  }
  // ----------------------------------------------------------------------------------


  
}
