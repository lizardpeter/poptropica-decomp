function zoomIn()
{
   if(easing < 0.1)
   {
      easing += 0.01;
   }
   this._x += (targetX - this._x) * easing;
   this._y += (targetY - this._y) * easing;
   if(Math.abs(targetX - this._x) < 1)
   {
      if(Math.abs(targetY - this._y) < 1)
      {
         runCrone();
         delete this.onEnterFrame;
      }
   }
}
function runCrone()
{
   world.window.play();
}
function wave()
{
   var centerX = char1.avatar.hand2._x - 60;
   var centerY = char1.avatar.hand2._y - 80;
   var angleX = 0;
   var angleY = 0;
   var range = 30;
   var xspeed = 0.07;
   var _loc2_ = 0.11;
   var wait = 0;
   char1.onEnterFrame = function()
   {
      char1.avatar.hand2._x = centerX + Math.sin(angleX) * range;
      char1.avatar.hand2._y = centerY + Math.sin(angleY) * range;
      angleX += xspeed;
      angleY += xspeed;
      wait++;
      if(wait > 90)
      {
         _root.camera.scene.finishBinoculars();
      }
   };
}
stop();
world._alpha = 100;
_root.convertToBitmap(world.bg, false);
_root.convertToBitmap(world.overlay, false);
_root.convertToBitmap(binoculars, false);
var easing = 0.04;
var targetX = -395;
var targetY = -104;
var playedViolin = false;
if(_root.camera.scene.char.avatar.checkEvent("ghost_playedViolin"))
{
   if(_root.camera.scene.char.avatar.checkEvent("ghost_sawCrone"))
   {
      playedViolin = false;
   }
   else
   {
      playedViolin = true;
   }
}
else
{
   playedViolin = false;
}
world.onEnterFrame = function()
{
   var _loc3_ = 320 - _xmouse;
   var _loc2_ = 240 - _ymouse;
   this._x += _loc3_ / 20;
   this._y += _loc2_ / 20;
   if(this._x > 50)
   {
      this._x = 50;
   }
   else if(this._x < -1100)
   {
      this._x = -1100;
   }
   if(this._y > 80)
   {
      this._y = 80;
   }
   else if(this._y < -1220)
   {
      this._y = -1220;
   }
   if(playedViolin)
   {
      if(Math.abs(targetX - this._x) < 100)
      {
         if(Math.abs(targetY - this._y) < 100)
         {
            this.onEnterFrame = zoomIn;
         }
      }
   }
};
