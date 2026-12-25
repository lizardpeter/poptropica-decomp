function liftOff()
{
   _root.takeClick._visible = true;
   _parent.char._visible = false;
   blade.play();
   ax = 0;
   ay = -0.5;
   wait = 0;
   onEnterFrame = fly;
}
function fly()
{
   vx += ax;
   vy += ay;
   vx *= damp;
   vy *= damp;
   this._x += vx;
   this._y += vy;
   wait++;
   if(wait > 90)
   {
      delete this.onEnterFrame;
      _parent.char.exitRoom(_parent.helicopterExit);
   }
}
function moveHit()
{
   this._x += vx;
   this._y += vy;
}
stop();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      _root.nextFrame();
      _parent.helicopterExit.targetFunction = function()
      {
         if(_root.desc == "MansionExterior" && !_root.avatar.checkEvent("cryptid_givenMission"))
         {
            _root.manualSay(_root.char, "I don't have permission\nto use this helicopter.");
            _root.popupClose.btnClose.onRelease();
         }
         else
         {
            _root.popup("Cryptid/helicopterMenu.swf", true, true);
         }
      };
   }
};
bg._x = bgVector._x;
bg._y = bgVector._y;
vx = 0;
vy = 0;
damp = 0.95;
dir = 1;
if(_root.camera.scene.flipShip)
{
   bgVector.logo._xscale *= -1;
   dir = -1;
}
var bgBitmap = new flash.display.BitmapData(bgVector._width + 10, bgVector._height + 10, true, 16777215);
bg.attachBitmap(bgBitmap, 1);
bgBitmap.draw(bgVector);
bgVector._visible = false;
