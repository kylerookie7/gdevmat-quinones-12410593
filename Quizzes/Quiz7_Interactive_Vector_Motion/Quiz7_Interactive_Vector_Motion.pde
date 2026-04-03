Walker[] walkers = new Walker[100];

void setup()
{
  size(1280, 720, P3D);
  camera(0, 0, Window.eyeZ, 0, 0, 0, 0, -1, 0);
  
  for (int i = 0; i < walkers.length; i++)
  {
    walkers[i] = new Walker();
    walkers[i].position = new PVector(random(Window.left, Window.right), random(Window.bottom, Window.top));
    walkers[i].scale = random(5, 20);
  }
}

void draw()
{
  background(80);
  
  PVector mouse = new PVector(mouseX - Window.windowWidth, -(mouseY - Window.windowHeight));
  
  for (int i = 0; i < walkers.length; i++)
  {
    PVector direction = PVector.sub(mouse, walkers[i].position);
    direction.normalize();
    direction.mult(0.2);
    walkers[i].acceleration = direction;
    
    walkers[i].update();
    walkers[i].render();
    walkers[i].checkEdges();
  }
}
