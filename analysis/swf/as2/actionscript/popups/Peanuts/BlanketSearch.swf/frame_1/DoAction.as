function grabLeaf()
{
   if(blowing && a > 0.7)
   {
      delete this.onRollOver;
      this.vx = 0;
      this.vy = 0;
      this.ax = ax;
      this.ay = ay;
      this.wx = 0;
      this.wy = 0;
      radians += 0.2;
      this.radians = radians;
      this.onEnterFrame = moveLeaf;
   }
}
function dropLeaf()
{
   this.onEnterFrame = throwLeaf;
}
function moveLeaf()
{
   this.vx += this.ax + this.wx;
   this.vy += this.ay + this.wy;
   this.vx *= damp;
   this.vy *= damp;
   this._x += this.vx;
   this._y += this.vy;
   this.radians += 0.1;
   this.wx = 0.8 * Math.cos(this.radians);
   this.wy = 0.8 * Math.sin(this.radians);
}
function throwLeaf()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._x < 0 || this._x > bx * 2 || this._y < 0 || this._y > by * 2)
   {
      this.removeMovieClip();
   }
}
function grabBlanket()
{
   delete this.onRollOver;
   delete this.onRelease;
   delete bg.onRollOver;
   _root.pointer.gotoAndStop("loading");
   this.t = 0;
   this.onEnterFrame = moveBlanket;
}
function moveBlanket()
{
   this.t += 1;
   this._rotation = 4 * Math.sin(this.t);
   if(this.t > 30)
   {
      delete this.onEnterFrame;
      _root.camera.scene.getBlanket();
   }
}
bx = 320;
by = 240;
r = 220;
numLeaves = 500;
depth = 10;
blowing = true;
ax = 0;
ay = 0;
lastX = _xmouse;
lastY = _ymouse;
damp = 0.9;
radians = 0;
blanket.onRollOver = _root.useArrow;
blanket.onRollOut = bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
bg.onRollOver();
blanket.onRelease = grabBlanket;
i = 1;
while(i <= numLeaves)
{
   depth++;
   leaf = attachMovie("Leaf","leaf" + depth,depth);
   leaf.gotoAndStop(Math.ceil(Math.random() * leaf._totalframes));
   leaf.r = Math.random() * r;
   leaf.radians = Math.random() * 3.141592653589793 * 2;
   leaf._x = bx - leaf.r * Math.cos(leaf.radians);
   leaf._y = by - leaf.r * Math.sin(leaf.radians);
   leaf._xscale = leaf._yscale = depth / 20 + Math.random() * 30 + 50;
   leaf._rotation = Math.random() * 360;
   if(depth > 100 || leaf.r > 70)
   {
      leaf.onRollOver = grabLeaf;
   }
   leaf.cacheAsBitmap = true;
   i++;
}
blanket.swapDepths(100);
onEnterFrame = function()
{
   ax = (_xmouse - lastX) / 20;
   ay = (_ymouse - lastY) / 20;
   a = Math.sqrt(ax * ax + ay * ay);
   lastX = _xmouse;
   lastY = _ymouse;
};
