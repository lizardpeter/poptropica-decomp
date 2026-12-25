function doSpray()
{
   addSprayBall();
}
function addSprayBall()
{
   sb = spray.attachMovie("SprayBall","sb" + spray.getNextHighestDepth(),spray.getNextHighestDepth());
   sb._x = _xmouse + Math.random() * 4 - 2;
   sb._y = _ymouse + Math.random() * 4 - 2;
   sb.vx = Math.random() * 2 - 1;
   sb.vy = Math.random() * 2 - 4;
   sb._xscale = sb._yscale = 50;
   sb.onEnterFrame = moveSprayBall;
}
function moveSprayBall()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 5;
   if(this._xscale >= 100)
   {
      delete this.onEnterFrame;
      this.cacheAsBitmap = true;
   }
}
function setHits()
{
   numHits = 7;
   i = 1;
   while(i <= numHits)
   {
      hit = this["hit" + i];
      hit.onEnterFrame = checkHit;
      hit._alpha = 0;
      i++;
   }
}
function checkHit()
{
   if(spraying && Math.abs(this._xmouse) < this._width / 2 && Math.abs(this._ymouse) < this._height / 2)
   {
      this._visible = false;
      delete this.onEnterFrame;
      numHits--;
   }
}
setHits();
ship.onRollOver = function()
{
   _root.pointer.gotoAndStop("target");
};
createEmptyMovieClip("spray",getNextHighestDepth());
var sprayGlow = new flash.filters.GlowFilter(6911107,1,6,6,8,1);
spray.filters = [sprayGlow];
onMouseDown = function()
{
   spray.onEnterFrame = doSpray;
   spraying = true;
};
onMouseUp = ship.onReleaseOutside = function()
{
   delete spray.onEnterFrame;
   spraying = false;
   if(numHits <= 0)
   {
      _root.camera.scene.finishRepair();
   }
};
