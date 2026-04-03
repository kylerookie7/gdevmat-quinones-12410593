public class Walker
{
  public float x;
  public float y;
  
  public float tx = 0, ty = 10000;
  
  public float tSize = 2000;
  
  public float tR = 3000;
  public float tG = 4000;
  public float tB = 5000;
  public float tA = 6000;
  
  void render()
  {
    float circleSize =  map(noise(tSize), 0, 1, 5, 150);
    
    float r = map(noise(tR), 0, 1, 0, 255);
    float g = map(noise(tG), 0, 1, 0, 255);
    float b = map(noise(tB), 0, 1, 0, 255);
    float a = map(noise(tA), 0, 1, 50, 100);
    
    fill(r, g, b, a);
    noStroke();
    
    circle(x, y, circleSize);
  }
  
  void perlinWalk()
  {
    x = map(noise(tx), 0, 1, -640, 640);
    y = map(noise(ty), 0, 1, -360, 360);
    
    tSize += 0.01f;
    
    tx += 0.01f;
    ty += 0.01f;
    
    tR += 0.01f;
    tG += 0.01f;
    tB += 0.01f;
  }
}
