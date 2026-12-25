speed = 0;
accel = 0;
onEnterFrame = function()
{
   if(Math.random() * 60 < 1)
   {
      accel = 0.4 * Math.round(Math.random()) - 0.2;
   }
   if(Math.abs(speed + accel) < 3)
   {
      speed += accel;
   }
   this._rotation += speed;
};
