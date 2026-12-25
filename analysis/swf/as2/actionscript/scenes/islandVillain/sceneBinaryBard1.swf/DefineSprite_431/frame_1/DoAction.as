function wobble()
{
   if(_parent.timeFrozen == false)
   {
      this.t += Math.abs(speed) / 10;
      this._rotation = this.mag * Math.cos(this.t);
      this._y = this.by + 2 * Math.sin(this.t);
   }
}
speed = 0;
accel = 0;
tX = this._x;
damp = 0.75;
leftBound = 2600;
rightBound = 3700;
var savedEOF;
var targ = this;
mScale = this._xscale;
i = 1;
while(i <= 4)
{
   l = this["l" + i];
   l.t = i;
   l.bx = l._x;
   l.by = l._y;
   l.mag = 20;
   l.onEnterFrame = wobble;
   i++;
}
head.t = 0;
head.by = head._y;
head.mag = 5;
head.onEnterFrame = wobble;
tail.t = -2;
tail.by = tail._y;
tail.mag = 5;
tail.onEnterFrame = wobble;
onEnterFrame = function()
{
   tX = targ._x;
   if(tX > rightBound)
   {
      tX = rightBound;
   }
   else if(tX < leftBound)
   {
      tX = leftBound;
   }
   if(tX < this._x - 30)
   {
      accel = -6;
      this._visible = true;
   }
   else if(tX > this._x + 30)
   {
      accel = 6;
      this._visible = true;
   }
   else
   {
      accel = 0;
      if(_parent.mouseHiding == true)
      {
         if(_parent.hole1.hitTest(this))
         {
            this._visible = false;
         }
         else if(_parent.hole2.hitTest(this))
         {
            this._visible = false;
         }
         else
         {
            this._visible = true;
         }
      }
   }
   speed += accel;
   speed *= damp;
   this._x += speed;
   if(speed < 0)
   {
      this._xscale = mScale;
   }
   else
   {
      this._xscale = - mScale;
   }
};
savedEOF = this.onEnterFrame;
