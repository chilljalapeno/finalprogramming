class Petal {
	color colour; 
	PVector position;

	void draw() {
		//bezier()		
	}
}

class Stem {
	
}

class Flower {
	ArrayList<Petal> petals;
	int petalCount;

	PVector position;
	Flower() {
		for(int i=0; i<petalCount; i+=1) {
			petals.add(new Petal());
		}
	}

	void draw() {
		for(Petal petal : petals) {
			petal.draw();
		}
	}
}
