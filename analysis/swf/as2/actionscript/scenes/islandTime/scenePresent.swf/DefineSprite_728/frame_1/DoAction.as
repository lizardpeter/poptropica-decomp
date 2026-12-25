speed = 1;
onEnterFrame = function()
{
   this._alpha += speed;
   if(this._alpha < 0)
   {
      speed = 1;
   }
   else if(this._alpha > 50)
   {
      speed = -1;
   }
};
