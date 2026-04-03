void setup()
{
  size (1020, 720, P3D);
  camera(0, 0, -(height/2.0) / tan(PI*30.0 / 180.0), 0, 0, 0, 0, -1, 0);
  background(0);
}

void draw()
{
  //Random Gaussian numbers console
  float gaussian = randomGaussian();
  println(gaussian);
  
  //x of the circle
  float standardDeviation = 150;
  float mean = width/2;
  float x = mean + standardDeviation * randomGaussian();
  
  noStroke();
  
  //color of the circle
  int r = int(random(256));
  int g = int(random(256));
  int b = int(random(256));
  int a = int(random(10, 100));
  fill (r, g, b, a);
  
  //random circle size
  float meanCircle = 37;
  float sdCircle = 11;
  float circleSize = meanCircle + sdCircle * randomGaussian();
  
  //random y
  float rngY = (random(0, height));
  
  //the circle
  circle(x, rngY, circleSize);
  
  if (frameCount % 300 == 0)
  {
    background(0);
  }
}
