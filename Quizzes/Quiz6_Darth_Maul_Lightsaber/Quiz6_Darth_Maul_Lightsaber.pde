void setup() {
  size(1080, 720, P3D);
  camera(0, 0, Window.eyeZ, 0, 0, 0, 0, -1, 0);
}

PVector mousePos() {
  float x = mouseX - Window.windowWidth / 2;
  float y = -(mouseY - Window.windowHeight / 2);
  return new PVector(x, y);
}

void draw() {
  background(0);

  PVector mouse = mousePos();

  PVector dir = mouse.copy();
  float halfLength = 150;
  dir.normalize();

  PVector tip = PVector.mult(dir, halfLength);
  PVector base = PVector.mult(dir, -halfLength);

  stroke(255, 0, 0);
  strokeWeight(20);
  line(base.x, base.y, tip.x, tip.y);

  stroke(255);
  strokeWeight(5);
  line(base.x, base.y, tip.x, tip.y);

  stroke(0);
  strokeWeight(10);
  float handleLength = 50;
  PVector handleStart = PVector.mult(dir, -handleLength/2);
  PVector handleEnd = PVector.mult(dir, handleLength/2);
  line(handleStart.x, handleStart.y, handleEnd.x, handleEnd.y);

  println("Magnitude of one side: " + halfLength);
}
