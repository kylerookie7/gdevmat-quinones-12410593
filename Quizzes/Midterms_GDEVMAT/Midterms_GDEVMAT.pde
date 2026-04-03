Mover blackHole;
Mover[] matters;
int numMatter = 100;
int resetFrames = 600;

void setup() {
  size(1280, 720, P3D);
  camera(0, 0, Window.eyeZ, 0, 0, 0, 0, -1, 0);
  
  blackHole = new Mover(random(width), random(height), 50);
  blackHole.setColor(255, 255, 255, 255);

  matters = new Mover[numMatter];
  for (int i = 0; i < numMatter; i++) {
    float x = (float) randomGaussian() * width/4 + width/2;
    float y = (float) randomGaussian() * height/4 + height/2;
    float s = random(5, 20);
    matters[i] = new Mover(x, y, s);
    matters[i].setColor(random(255), random(255), random(255), 255);
  }
}

void draw() {
  background(0);

  blackHole.render();

  for (int i = 0; i < numMatter; i++) {
    PVector direction = PVector.sub(blackHole.position, matters[i].position);
    direction.normalize();
    direction.mult(2);
    matters[i].position.add(direction);
    matters[i].render();
  }

  if (frameCount % resetFrames == 0) {
    blackHole = new Mover(random(width), random(height), 50);
    blackHole.setColor(255, 255, 255, 255);
    for (int i = 0; i < numMatter; i++) {
      float x = (float) randomGaussian() * width/4 + width/2;
      float y = (float) randomGaussian() * height/4 + height/2;
      float s = random(5, 20);
      matters[i] = new Mover(x, y, s);
      matters[i].setColor(random(255), random(255), random(255), 255);
    }
  }
}
