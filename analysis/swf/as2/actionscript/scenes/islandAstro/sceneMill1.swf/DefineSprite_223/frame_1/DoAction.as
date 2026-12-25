t = 0;
startY = this._y;
ax = 0;
speed = 0;
mp = _parent.hoverHit;
limit = 2365;
onEnterFrame = function()
{
   t += 0.1;
   this._y = startY + 10 * Math.sin(t);
   mp._y = this._y;
   if(Math.abs(speed + ax) < 24)
   {
      speed += ax;
   }
   this._x += speed;
   mp._x = this._x;
   mp.speed = speed;
   if(_parent.char.currentHit == mp)
   {
      ax = (_parent._xmouse - this._x) / 200;
   }
   else
   {
      ax = 0;
      speed *= 0.9;
   }
   this._rotation = mp._rotation = speed / 2;
   if(this._x < limit)
   {
      speed *= 0.5;
      this._x = limit;
   }
   else if(this._x > _parent.rightLimit)
   {
      speed *= 0.5;
      this._x = _parent.rightLimit;
   }
   var _loc3_;
   if(Math.random() < 0.5)
   {
      _loc3_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_.xVel = (- Math.random()) * 4 - 2;
      _loc3_.yVel = Math.random() * 2 + 2;
      _loc3_._x = this._x - 82;
      _loc3_._y = this._y + 44;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
      _loc3_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_.xVel = Math.random() * 4 + 2;
      _loc3_.yVel = Math.random() * 2 + 2;
      _loc3_._x = this._x + 82;
      _loc3_._y = this._y + 44;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
   }
};
