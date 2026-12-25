function runEngines()
{
   engine1.onEnterFrame = engine1.moveEngine;
   engine2.onEnterFrame = engine2.moveEngine;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         vx += ax;
         vy += ay;
         this._x += vx;
         this._y += vy;
         this._rotation += 0.1;
         if(this._y < -200)
         {
            delete onEnterFrame;
            _root.takeClick._visible = false;
         }
      }
      var _loc4_;
      if(Math.random() < 0.5)
      {
         _loc4_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
         _loc4_.xVel = Math.random() * 3 - 1;
         _loc4_.yVel = Math.random() * 2 + 4;
         _loc4_._x = this._x + 10;
         _loc4_._y = this._y + 90;
         _loc4_._xscale = _loc4_._yscale = Math.random() * 50 + 50;
         _loc4_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
         _loc4_.xVel = Math.random() * 4 + 2;
         _loc4_.yVel = (- Math.random()) * 2 + 2;
         _loc4_._x = this._x + 65;
         _loc4_._y = this._y - 60;
         _loc4_._xscale = _loc4_._yscale = Math.random() * 50 + 50;
      }
   };
}
stop();
t = 0;
vx = 0;
vy = 0;
ax = 0.04;
ay = -0.16;
engine1.moveEngine = engine1.onEnterFrame;
engine2.moveEngine = engine2.onEnterFrame;
delete engine1.onEnterFrame;
delete engine2.onEnterFrame;
