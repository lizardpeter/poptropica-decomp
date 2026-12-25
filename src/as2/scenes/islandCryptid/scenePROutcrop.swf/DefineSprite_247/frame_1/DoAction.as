function explode()
{
   createEmptyMovieClip("timer_mc", _parent._parent.getNextHighestDepth());
   timer_mc.onEnterFrame = function()
   {
      if(SplintersInitialized != true)
      {
         SplintersInitialized = true;
         for(j = 1; j < NumberOfSplinters + 1; j++)
         {
            XVariance = -eval("s" + j)._x;
            if(XVariance < 0)
            {
               eval("s" + j).RotationSpeed = random(30);
            }
            else
            {
               eval("s" + j).RotationSpeed = -random(30);
            }
            eval("s" + j).VelocityY = 0 - (random(30) + 15);
            eval("s" + j).VelocityX = XVariance / 3 + random(4);
         }
      }
      else
      {
         for(j = 1; j < NumberOfSplinters + 1; j++)
         {
            eval("s" + j)._y += eval("s" + j).VelocityY * secsPerStep;
            eval("s" + j)._x -= eval("s" + j).VelocityX * secsPerStep;
            eval("s" + j).VelocityY += Acceleration * secsPerStep;
            eval("s" + j)._rotation += eval("s" + j).RotationSpeed;
         }
      }
   };
}
NumberOfSplinters = 13;
var secsPerStep = 0.95;
var Acceleration = 3;
SplintersInitialized = false;
