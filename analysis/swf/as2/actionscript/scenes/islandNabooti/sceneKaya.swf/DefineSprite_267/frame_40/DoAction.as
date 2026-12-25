stop();
speedFactor = 15;
startX = _X;
startY = _Y;
t = Math.random() * 3;
leg1.startY = leg1._y;
leg2.startY = leg2._y;
leg3.startY = leg3._y;
leg4.startY = leg4._y;
tSpeed = 0.02;
speed = 0;
onEnterFrame = function()
{
   t += tSpeed;
   _X = _X + speed;
   if(speed > -3)
   {
      speed -= 0.2;
   }
   _Y = startY + speed * Math.sin((t + 3) * speedFactor);
   _rotation = (_Y - startY) / 4;
   leg1._rotation = speed * Math.sin((t + 0) * (- speedFactor));
   leg2._rotation = speed * Math.sin((t + 1.5) * (- speedFactor));
   leg3._rotation = speed * Math.sin((t + 2) * (- speedFactor));
   leg4._rotation = speed * Math.sin((t + 3.5) * (- speedFactor));
   leg1._y = leg1.startY + speed * Math.cos((t + 0) * speedFactor);
   leg2._y = leg2.startY + speed * Math.cos((t + 1.5) * speedFactor);
   leg3._y = leg3.startY + speed * Math.cos((t + 2) * speedFactor);
   leg4._y = leg4.startY + speed * Math.cos((t + 3.5) * speedFactor);
   if(this._x < 1740)
   {
      delete onEnterFrame;
      _parent.removeTortoise();
      this._visible = true;
      head.nextFrame();
   }
};
