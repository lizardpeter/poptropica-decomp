function init()
{
   onEnterFrame = float;
   if(_root.desc == "LochCastle")
   {
      scene.helicopter.loadMovie("scenes/islandCryptid/assets/helicopter.swf");
   }
   else
   {
      _root.nextFrame();
   }
   switch(_root.desc)
   {
      case "LochCastle":
         scene.boatExitLeft.desc = ["LochRocksIslands", 950, 850];
         scene.boatExitRight._visible = false;
         break;
      case "LochRocksIslands":
         scene.boatExitLeft.desc = ["LochCoveNessie", 1290, 870];
         scene.boatExitRight.desc = ["LochCastle", 415, 2130];
         break;
      case "LochCoveNessie":
         scene.boatExitLeft._visible = false;
         scene.boatExitRight.desc = ["LochRocksIslands", 950, 850];
         break;
   }
   scene.boatExitLeft.targetFunction = function()
   {
      _root.takeClick._visible = true;
      speed = -1.5;
      exitClip = this;
   };
   scene.boatExitRight.targetFunction = function()
   {
      _root.takeClick._visible = true;
      speed = 1.5;
      exitClip = this;
   };
}
function float()
{
   t += 0.1;
   _x += speed;
   _y = by + 3 * Math.sin(t);
   _rotation = -1 * Math.cos(t);
   if(speed != 0)
   {
      scene.BoatGuide.targetX = scene.BoatGuide._x;
      wait++;
      if(wait > 90)
      {
         delete this.onEnterFrame;
         _root.char.exitRoom(exitClip);
      }
   }
}
function moveHit()
{
   this._x += speed;
   this._y = _y - 18;
   this.speed = speed;
   this._rotation = _rotation;
}
stop();
scene = _root.camera.scene;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      init();
   }
};
bg._x = bgVector._x;
bg._y = bgVector._y;
speed = 0;
t = 0;
by = _y;
wait = 0;
dir = 1;
if(scene.flipShip)
{
   bgVector.logo._xscale *= -1;
   dir = -1;
}
var bgBitmap = new flash.display.BitmapData(bgVector._width + 10, bgVector._height + 10, true, 16777215);
bg.attachBitmap(bgBitmap, 1, "never", true);
bgBitmap.draw(bgVector);
bgVector._visible = false;
