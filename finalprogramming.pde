// This variable is here to trigger a global debug mode
// Debug mode will show on the screen different rectangles that display information on how the things
// are drawn. It is for testing purposes and should only be enabled in the development phase.
boolean isDebugMode = true;

ArrayList<Butterfly> butterflies;
int butterflyCount = 10;

void setup() {
	size(500, 500);

	butterflies = new ArrayList<Butterfly>();
	for(int i=0; i<butterflyCount; i+=1) {
		butterflies.add(new Butterfly(new PVector(250, 250), new PVector(random(-0.3, 0.3), random(-0.2, 0.2))));
	}
}

void draw() {
	background(125);
	for(Butterfly butterfly : butterflies) {
		butterfly.update();
	}
}

