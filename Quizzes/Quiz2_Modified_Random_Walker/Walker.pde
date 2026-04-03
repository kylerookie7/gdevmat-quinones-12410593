class Walker
{
  float x = 0;
  float y = 0;
  
 void render()
 {
   int r = int(random(256));
   int g = int(random(256));
   int b = int(random(256));
   int a = int(random(50, 101));
   fill(r, g, b, a);
   circle(x, y, 30);
 }
 
 void randomWalk()
 {
   int rng = int(random(8));
   
   if (rng == 0)
   {
     y+=7;
   }
   else if (rng == 1)
   {
     y-=7;
   }
   else if (rng == 2)
   {
     x+=7;
   }
   else if(rng == 3)
   {
     x-=7;
   }
   else if(rng == 4)
   {
     x+=7;
     y+=7;
   }
   else if(rng == 5)
   {
     x-=7;
     y-=7;
   }
   else if(rng == 6)
   {
     x-=7;
     y+=7;
   }
   else if(rng == 7)
   {
     x+=7;
     y-=7;
   }
 }
 
   void randomWalkBiased()
   {
     float chance = (random(1));
     
     if (chance <= .40)
     {
       x+=7;
     }
     else if( chance > .40  && chance  <= .60)
     {
       x-=7;
     }
     else if( chance > .60  && chance  <= .80)
     {
       y+=7;
     }
     else if( chance > .80  && chance  <= 1)
     {
       y-=7;
     }
   }
}
