
void setup()
{
  size(1280, 720, P3D);
  camera(0, 0, -(height/2.0) / tan(PI*30.0 / 180.0), 0, 0, 0, 0, -1, 0);
}

void draw()
{
  background(0);
  
  //circle(0, 0, 15);
  
  //strokeWeight(2);
  //color white = color(255, 255, 255);
  //fill (white);
  //stroke (white);
  //line(-75, -75, 75, 75);
  ////right side
  //line (30, 30, 30, -30);
  //line (60, 30, 60, -30);
  //line (90, 30, 90, -30);
  //line (120, 30, 120, -30);
  //line (150, 30, 150, -30);
  //line (180, 30, 180, -30);
  //line (210, 30, 210, -30);
  //line (240, 30, 240, -30);
  //line (270, 30, 270, -30);
  //line (300, 30, 300, -30);
  ////left side
  //line (-30, 30, -30, -30);  
  //line (-60, 30, -60, -30);
  //line (-90, 30, -90, -30);
  //line (-120, 30, -120, -30);
  //line (-150, 30, -150, -30);
  //line (-180, 30, -180, -30);
  //line (-210, 30, -210, -30);
  //line (-240, 30, -240, -30);
  //line (-270, 30, -270, -30);
  //line (-300, 30, -300, -30);
  ////top
  //line (30, 30, -30, 30);
  //line (30, 60, -30, 60);
  //line (30, 90, -30, 90);
  //line (30, 120, -30, 120);
  //line (30, 150, -30, 150);
  //line (30, 180, -30, 180);
  //line (30, 210, -30, 210);
  //line (30, 240, -30, 240);
  //line (30, 270, -30, 270);
  //line (30, 300, -30, 300);
  ////bottom
  //line (30, -30, -30, -30);
  //line (30, -60, -30, -60);
  //line (30, -90, -30, -90);
  //line (30, -120, -30, -120);
  //line (30, -150, -30, -150);
  //line (30, -180, -30, -180);
  //line (30, -210, -30, -210);
  //line (30, -240, -30, -240);
  //line (30, -270, -30, -270);
  //line (30, -300, -30, -300);
  
  drawCartesianPlane();
  drawLinearFunction();
  drawQuadraticFunction();
  drawCircle();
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
    f(x) = x + 2
    let x be 4, then y = 6  (4,6);
    let x be -5, then y = -3 (-5,-3);
  */
  
  color red = color (255, 0, 0);
  fill (red);
  noStroke();
  
  for (int x = -200; x <= 200; x++)
  {
   circle(x, x + 2, 5);  
  }
}

void drawQuadraticFunction()
{
 /*
   f(x) = x^2 + 15x - 3;
 */
 
 color green = color(0, 255, 0);
 fill (green);
 stroke (green);
 
 for (float x = -300; x <= 300; x += 0.1f)
 {
   circle(x * 10, ((float)Math.pow(x, 2) + (x * 15) - 3), 5);
 }
}

void drawCircle()
{
  color blue = color(0, 0, 255);
  fill (blue);
  stroke (blue);
  float radius = 50;
  
  for (int x = 0; x <= 360; x++)
  {
    circle((float)Math.cos(x) * radius, (float)Math.sin(x) * radius, 5);
  }
  
}
