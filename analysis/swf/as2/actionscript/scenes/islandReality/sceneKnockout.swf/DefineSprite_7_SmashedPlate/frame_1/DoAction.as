var secsPerStep = 0.95;
var Acceleration = 1.5;
for(mc in this)
{
   if(typeof this[mc] == "movieclip")
   {
      XVariance = - this[mc]._x;
      if(XVariance < 0)
      {
         this[mc].RotationSpeed = random(30);
      }
      else
      {
         this[mc].RotationSpeed = - random(30);
      }
      this[mc].VelocityY = -5;
      this[mc].VelocityX = XVariance / 7;
   }
}
onEnterFrame = function()
{
   for(mc in this)
   {
      if(typeof this[mc] == "movieclip")
      {
         this[mc]._y += this[mc].VelocityY * secsPerStep;
         this[mc]._x -= this[mc].VelocityX * secsPerStep;
         this[mc].VelocityY += Acceleration * secsPerStep;
         this[mc]._rotation += this[mc].RotationSpeed;
      }
   }
};
