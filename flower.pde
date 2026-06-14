// TODO(Me): Add the msds algorithm here
// 
class Petal {
	color colour; 
	PVector size;
	float angle;
	
	Petal(color colour, PVector size, float angle) {
		this.colour = colour;
		this.size = size;
		this.angle = angle;
	}

	void draw() {
		fill(colour);
		noStroke();
		pushMatrix();
		rotate(radians(angle));
		bezier(
			0, 0,
			- size.x / 2, -size.y / 4,
			- size.x / 2, -size.y / 1.5,
			0, -size.y
		);
		bezier(
			0, 0,
			size.x / 2, -size.y / 4,
			size.x / 2, -size.y / 1.5,
			0, -size.y
		);
		popMatrix();
	}
}

class Stem {
  float rotation;
  float mass;
  float force;
  float angularAcceleration;
  float angularVelocity;
  float angle;
  float damping;
  float springConstant;
  PVector position;

  Stem(PVector position) {
		this.springConstant = 0.2;
		this.damping = 0.5;
		this.mass = 2.5;

    this.position = position;
    rotation = 0.0;
    force = 0;
    angularVelocity = 0;
    angularAcceleration = 0;
    angle = 0;
  }

  void update() {
  	angularVelocity += -force / mass;
    float velocity = angularVelocity;
    angle += velocity;
    force = angle * springConstant + (velocity) * damping;
  }

  void draw() {
		strokeWeight(5);
		stroke(color(100, 255, 50));
    pushMatrix();
    translate(position.x, position.y);
    rotate(angle);
		line(0, position.y, 0, 0);
    translate(0, -height + position.y);
    popMatrix();
		strokeWeight(1);
  }
}

class Flower {
	ArrayList<Petal> petals = new ArrayList<Petal>();
	Stem stem;
	int petalCount = 10;
	color colour;

	PVector position;
	Flower(PVector position, color colour) {
		this.colour = colour;
		this.position = position;
		stem = new Stem(position);

		float startAngle = -45;
		float stepAngle = 12;

		for(int i=0; i<petalCount; i+=1) {
				float n = noise(i * 0.2);
				float r = red(colour) + map(n, 0, 1, -30, 30);
				float g = green(colour) + map(n, 0, 1, -30, 30);
				float b = blue(colour) + map(n, 0, 1, -30, 30);
				petals.add(new Petal(color(r, g, b), new PVector(30, 70), startAngle + i * stepAngle));
		}
	}

	void draw() {
		stem.draw();
		pushMatrix();
		translate(position.x, position.y);
		rotate(stem.angle);
		for(Petal petal : petals) {
			petal.draw();
		}
		popMatrix();
	}

	void update() {
		draw();
		stem.update();
	}
}
