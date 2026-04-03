float amplitude = 25;
float frequency = .05;
float phase = 0;


void setup()
{
  size(1280, 720, P3D);
  camera(0, 0, -(height/2.0) / tan(PI*30.0 / 180.0), 0, 0, 0, 0, -1, 0);
}

void draw()
{
  background(0);
  
  drawCartesianPlane();
  drawLinearFunction();
  drawQuadraticFunction();
  //drawCircle();
  drawSineWave();
}

void drawCartesianPlane()
{
  strokeWeight(1);
  color white = color(255, 255, 255);
  fill (white);
  stroke (white);
  line (300, 0, -300, 0);
  line (0, 300, 0, -300);
  
  // easier using loops
  for (int i = -300; i <= 300; i+= 10)
  {
    line(i, -2, i, 2);
    line(-2, i, 2, i);
  }
}

void drawLinearFunction()
{
  /*
    f(x) = -5x + 30
  */
  
  color red = color (160, 32, 240);
  fill (red);
  noStroke();
  
  for (int x = -300; x <= 300; x++)
  {
   circle(x, (float)(-x * 5)+ 30, 5);  
  }
}

void drawQuadraticFunction()
{
 /*
   f(x) = x^2 + 15x - 3;
 */
 
 color green = color(255, 255, 0);
 fill (green);
 stroke (green);
 
 for (float x = -300; x <= 300; x += 0.1f)
 {
   circle(x * 10, ((float)Math.pow(x, 2) + (x * 15) - 3), 5);
 }
}

//void drawCircle()
//{
//  color blue = color(255, 0, 0);
//  fill (blue);
//  stroke (blue);
//  float radius = 50;
  
//  for (int x = 0; x <= 360; x++)
//  {
//    circle((float)Math.cos(x) * radius, (float)Math.sin(x) * radius, 5);
//  }
  
//}

void drawSineWave()
{
  color blue = color (0, 0, 255);
  fill (blue);
  noStroke();
  
  for (float x = -300; x <= 300; x += 1)
  {
    float y = amplitude * sin(frequency * x + phase);
    circle(x, y, 5);
  }
    phase += .05;
}
