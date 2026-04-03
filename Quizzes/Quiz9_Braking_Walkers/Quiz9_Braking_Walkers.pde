Walker[] walkers = new Walker[8];
PVector accelerationForce = new PVector(0.2, 0);

void setup()
{
  size(1280, 720, P3D);
  camera(0, 0, Window.eyeZ, 0, 0, 0, 0, -1, 0);

  for (int i = 0; i < walkers.length; i++)
  {
    walkers[i] = new Walker();

    walkers[i].mass = i + 1;
    walkers[i].scale = walkers[i].mass * 15;

    float posY = 2 * (Window.windowHeight / walkers.length) * (i - (walkers.length / 2));
    walkers[i].position = new PVector(Window.left, posY);

    walkers[i].setColor(random(255), random(255), random(255));
  }
}

void draw()
{
  background(80);

  for (int i = 0; i < walkers.length; i++)
  {
    float mew = 0.01f;

    if (walkers[i].position.x > 0)
    {
      mew = 0.4f;
    }

    float normal = 1;
    float frictionMagnitude = mew * normal;

    PVector friction = walkers[i].velocity.copy();
    friction.mult(-1);
    friction.normalize();
    friction.mult(frictionMagnitude);

    walkers[i].applyForce(friction);
    walkers[i].applyForce(accelerationForce);

    walkers[i].update();
    walkers[i].render();
  }
}

void mouseClicked()
{
  for (int i = 0; i < walkers.length; i++)
  {
    walkers[i].velocity.mult(0);
    walkers[i].acceleration.mult(0);

    float posY = 2 * (Window.windowHeight / walkers.length) * (i - (walkers.length / 2));
    walkers[i].position = new PVector(Window.left, posY);
  }
}
