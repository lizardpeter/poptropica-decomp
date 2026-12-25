velX = 0;
velY = 0;
damp = 0.95;
hitting = false;
onEnterFrame = function()
{
   accelX = (- tire._x) / 20;
   accelY = (- tire._y) / 20;
   velX += accelX;
   velY += accelY;
   velX *= damp;
   velY *= damp;
   tire._x += velX;
   tire._y += velY;
   if(tire.hitTest(_parent.char.avatar.hit))
   {
      if(!hitting)
      {
         velX = _parent.char.speed;
         velY = _parent.char.vSpeed;
      }
      hitting = true;
   }
   else
   {
      hitting = false;
   }
   clear();
   lineStyle(3,0);
   moveTo(tire._x,tire._y);
   lineTo(0,- offset);
   mp._x = this._x + tire._x;
   mp._y = this._y + 10 + tire._y;
   mp.speed = velX;
};
