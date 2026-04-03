Walker[] walkers = new Walker[10];

void setup()
{
  size(1280, 720, P3D);
  camera(0, 0, Window.eyeZ, 0, 0, 0, 0, -1, 0);

  for (int i = 0; i < walkers.length; i++)
  {
    walkers[i] = new Walker();

    walkers[i].mass = random(1, 10);
    walkers[i].scale = walkers[i].mass * 15;

    walkers[i].position = new PVector(
      random(Window.left, Window.right),
      random(Window.bottom, Window.top)
    );

    walkers[i].setColor(
      random(255),
      random(255),
      random(255)
    );
  }
}

void draw()
{
  background(255);

  for (int i = 0; i < walkers.length; i++)
  {
    for (int j = 0; j < walkers.length; j++)
    {
      if (i != j)
      {
        walkers[i].applyForce(
          walkers[j].calculateAttraction(walkers[i])
        );
      }
    }
  }

  for (int i = 0; i < walkers.length; i++)
  {
    walkers[i].update();
    walkers[i].render();
    walkers[i].checkEdges();
  }
}
