speed = 4;
wait = 0;
maxWait = 62;
onEnterFrame = function()
{
   if(this._x > 1685 && wait < maxWait)
   {
      wait++;
      if(speed > 0.1)
      {
         speed += (- speed) / 8;
      }
      else
      {
         speed = 0;
      }
   }
   else
   {
      speed += (4 - speed) / 8;
   }
   this._x += speed;
   hitClip.speed = speed;
   hitClip._x = this._x;
   pully._rotation += speed;
   if(this._x > _parent.rightLimit)
   {
      this._x = 0;
      wait = 0;
      carrots.setCarrots();
   }
};
