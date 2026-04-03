Liquid ocean = new Liquid(0, -100, Window.right, Window.bottom, 0.1f);
Walker[] walkers = new Walker[10];

PVector wind = new PVector(0.1, 0);

void setup()
{
  size(1280, 720, P3D);
  camera(0, 0, Window.eyeZ, 0, 0, 0, 0, -1, 0);

  float spacing = Window.widthPx / walkers.length;

  for (int i = 0; i < walkers.length; i++)
  {
    walkers[i] = new Walker();

    walkers[i].mass = random(1, 10);
    walkers[i].scale = walkers[i].mass * 10;

    float posX = Window.left + spacing * i;
    float posY = Window.top + 50;

    walkers[i].position = new PVector(posX, posY);

    walkers[i].setColor(random(255), random(255), random(255));
  }
}

void draw()
{
  background(255);

  ocean.render();

  for (int i = 0; i < walkers.length; i++)
  {
    walkers[i].render();
    walkers[i].update();

    PVector gravity = new PVector(0, -0.15f * walkers[i].mass);
    walkers[i].applyForce(gravity);

    walkers[i].applyForce(wind);

    if (ocean.isCollidingWith(walkers[i]))
    {
      PVector dragForce = ocean.calculateDragForce(walkers[i]);
      walkers[i].applyForce(dragForce);
    }

    if (walkers[i].position.y <= Window.bottom)
    {
      walkers[i].position.y = Window.bottom;
      walkers[i].velocity.y *= -1;
    }
  }
}
