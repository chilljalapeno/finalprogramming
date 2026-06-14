boolean isDebugMode = false;

ArrayList<Butterfly> butterflies;
ArrayList<Flower> flowers;

int flowerCount = 20;
int butterflyCount = 30;
Mountain mountain;

void setup() {
	size(500, 500);

	butterflies = new ArrayList<Butterfly>();
	flowers = new ArrayList<Flower>();
	mountain = new Mountain();

	for(int i=0; i<butterflyCount; i+=1) {
		butterflies.add(new Butterfly(new PVector(width/2, height/2)));
	}

	float flowerDistance = 70;
	while(flowers.size() < flowerCount) {
		float r = random(0, 255);
		float g = random(0, 255);
		float b = random(0, 255);

		float startX = random(50, width-50);
		float startY = random(300, height-50);
		PVector position = new PVector(startX, startY); 

		for(int i=0; i<flowers.size(); i+=1) {
			if(position.dist(flowers.get(i).position) < flowerDistance) {
				break;		
			}
		}
		flowers.add(new Flower(position, color(r, g, b)));
	}
}

void draw() {
	background(255);

	mountain.draw();

	for(Butterfly butterfly : butterflies) {
		butterfly.update(butterflies);
	}

	for(Flower flower : flowers) {
		flower.update();		
	}
}

void mousePressed() {
	for(Butterfly butterfly : butterflies) {
		butterfly.isPressed();
	}

	if (mouseButton == RIGHT) {
		if(mouseY < width / 2) {
			butterflies.add(new Butterfly(new PVector(mouseX, mouseY)));
		}
	}

	if(mouseY > width / 2) {
		for(Flower flower : flowers) {
			flower.stem.force = 1.0;
		}
	}
	
}
