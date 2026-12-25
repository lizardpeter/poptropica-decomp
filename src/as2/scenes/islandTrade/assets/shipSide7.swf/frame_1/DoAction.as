function startRock(clip)
{
   clip.t = 0;
   clip.by = clip._y;
   clip.onEnterFrame = rock;
}
function rock()
{
   this.t += 0.05;
   this._y = this.by + 10 * Math.sin(this.t);
}
stop();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      _root.camera.scene.loadTrade();
      startRock(this);
   }
};
bg._x = bgVector._x;
bg._y = bgVector._y;
dir = 1;
if(_root.camera.scene.flipShip)
{
   dir = -1;
}
var bgBitmap = new flash.display.BitmapData(bgVector._width + 10, bgVector._height + 10, true, 16777215);
bg.attachBitmap(bgBitmap, 1);
bgBitmap.draw(bgVector);
bgVector._visible = false;
