function aim()
{
   delX = _parent._xmouse - this._x;
   delY = _parent._ymouse - this._y;
   radians = Math.atan(delY / delX);
   if(delX > 0)
   {
      radians += 3.141592653589793;
   }
   this._rotation = _parent.bow._rotation = 180 * radians / 3.141592653589793;
}
function shoot()
{
   vy += 1.5;
   this._x += vx;
   this._y += vy;
   if(this._y > _parent.downLimit)
   {
      reset();
      return undefined;
   }
   radians = Math.atan(vy / vx);
   if(delX > 0)
   {
      radians += 3.141592653589793;
   }
   this._rotation = 180 * radians / 3.141592653589793;
   if(hit.hitTest(_parent.missileTarget))
   {
      waitForLand();
   }
   drawRope();
}
function drawRope()
{
   if(roped)
   {
      midDelX = (baseX + this._x) / 2 - midX;
      midDelY = (baseY + this._y) / 2 - midY;
      midX += midDelX / 20;
      midY += midDelY / 20;
      _parent.rope.clear();
      _parent.rope.lineStyle(5,3615501);
      _parent.rope.moveTo(baseX,baseY);
      _parent.rope.curveTo(midX,midY,this._x,this._y);
      _parent.rope.lineStyle(3,14728255);
      _parent.rope.moveTo(baseX,baseY);
      _parent.rope.curveTo(midX,midY,this._x,this._y);
      if(Math.abs(midDelX) < 1 && Math.abs(midDelY) < 1)
      {
         delete onEnterFrame;
      }
   }
}
function waitForLand()
{
   nextFrame();
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 20)
      {
         land();
      }
   };
}
function land()
{
   if(roped)
   {
      if(!_parent.char.avatar.checkEvent("reachedPrincessDoor"))
      {
         _parent.char.avatar.completeEvent("reachedPrincessDoor");
      }
      _parent.doorExit._visible = true;
      _parent.doorHit.id = "hit";
      _root.takeClick._visible = false;
      onEnterFrame = drawRope;
      _parent.panChar = _parent.char;
      delX = this._x - baseX;
      delY = this._y - baseY;
      dist = Math.sqrt(delX * delX + delY * delY);
      radians = Math.atan(delY / delX);
      degrees = 180 * radians / 3.141592653589793;
      if(Math.abs(degrees) < 70)
      {
         _parent.ropeHit._x = (baseX + this._x) / 2;
         _parent.ropeHit._y = (baseY + this._y) / 2;
         _parent.ropeHit._xscale = dist;
         _parent.ropeHit._rotation = degrees;
         _parent.ropeHit.id = "hit";
      }
      _parent.missileHit._x = this._x;
      _parent.missileHit._y = this._y;
      _parent.missileHit._rotation = this._rotation;
      delete onPress;
      delete onRelease;
      delete onReleaseOutside;
      delete onRollOver;
   }
   else
   {
      _root.takeClick._visible = false;
      _parent.panChar = _parent.char;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 10)
         {
            reset();
         }
      };
   }
}
function reset()
{
   gotoAndStop(1);
   _root.takeClick._visible = false;
   _parent.panChar = _parent.char;
   delete onEnterFrame;
   this._x = baseX;
   this._y = baseY;
   this._rotation = _parent.bow._rotation;
   _parent.bow.prevFrame();
   _parent.rope.clear();
}
stop();
vx = 0;
vy = 0;
mag = 45;
baseX = midX = this._x;
baseY = midY = this._y;
onRollOver = _root.useArrow;
onPress = function()
{
   onEnterFrame = aim;
};
onRelease = onReleaseOutside = function()
{
   _root.takeClick._visible = true;
   _parent.bow.nextFrame();
   vx = (- mag) * Math.cos(radians);
   vy = (- mag) * Math.sin(radians);
   onEnterFrame = shoot;
   _parent.panChar = this;
   _parent.ropeHit.id = null;
   if(_parent.char.currentHit == _parent.ropeHit)
   {
      _parent.char.currentHit = null;
      _parent.char.ground = _parent.baseGround;
   }
   midX = this._x;
   midY = this._y;
};
