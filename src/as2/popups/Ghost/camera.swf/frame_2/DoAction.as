function zoomIn()
{
   if(easing < 0.1)
   {
      easing += 0.01;
   }
   this._x += (targetX - this._x) * easing;
   this._y += (targetY - this._y) * easing;
   if(Math.abs(targetX - this._x) < 40)
   {
      if(Math.abs(targetY - this._y) < 40)
      {
         takePicture();
         delete this.onEnterFrame;
      }
   }
}
function takePicture()
{
   shutter.play();
}
function pictureTaken()
{
   _root.camera.scene.PictureTaken();
}
stop();
_root.convertToBitmap(world.bg, false);
var easing = 0.04;
var targetX = -400;
var targetY = -355;
world.onEnterFrame = function()
{
   var _loc3_ = 320 - _xmouse;
   var _loc2_ = 240 - _ymouse;
   this._x += _loc3_ / 20;
   this._y += _loc2_ / 20;
   if(this._x > -105)
   {
      this._x = -105;
   }
   else if(this._x < -1660)
   {
      this._x = -1660;
   }
   if(this._y > -185)
   {
      this._y = -185;
   }
   else if(this._y < -525)
   {
      this._y = -525;
   }
   if(Math.abs(targetX - this._x) < 100)
   {
      if(Math.abs(targetY - this._y) < 100)
      {
         this.onEnterFrame = zoomIn;
      }
   }
};
