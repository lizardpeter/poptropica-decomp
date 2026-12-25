t = 0;
speed = 0.3;
onEnterFrame = function()
{
   t += speed;
   this._alpha = 80 + 20 * Math.sin(t);
   if(Math.random() * 5 < 1)
   {
      speed = Math.random() * 0.7 + 0.1;
   }
};
