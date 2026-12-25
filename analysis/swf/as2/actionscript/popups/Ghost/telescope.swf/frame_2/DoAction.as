function adjust()
{
   var _loc3_;
   var _loc2_;
   var _loc1_;
   var _loc4_;
   if(adjusting)
   {
      _loc3_ = Math.atan2(_ymouse - telescope.knob._y,_xmouse - telescope.knob._x);
      _loc2_ = _loc3_ / 3.141592653589793 * 180;
      telescope.knob._rotation = _loc2_;
      _loc1_ = 0;
      if(Math.abs(_loc2_ + blurSeed) < maxBlur)
      {
         _loc1_ = Math.abs(_loc2_ + blurSeed);
      }
      else
      {
         _loc1_ = maxBlur;
      }
      if(_loc1_ < 1)
      {
         _loc1_ = 1;
      }
      currBlur = _loc1_;
      _loc4_ = new flash.filters.BlurFilter(_loc1_,_loc1_,2);
      world.filters = [_loc4_];
   }
}
function closeTelescope()
{
   _root.camera.scene.closeTelescope();
}
stop();
_root.convertToBitmap(world.bg,false);
_root.convertToBitmap(telescope.bg,false);
var maxBlur = 40;
var currBlur = 20;
var speed = 0;
var topSpeed = 20;
var flicker = 0;
var blurSeed = 20;
var myBlurFilter = new flash.filters.BlurFilter(blurSeed,blurSeed,2);
world.filters = [myBlurFilter];
var fionaSent = false;
if(_root.camera.scene.char.avatar.checkEvent("ghost_fionaSentYou"))
{
   fionaSent = true;
   world.lighthouse.gotoAndStop("topStop");
}
world.onEnterFrame = function()
{
   var _loc2_ = 320 - _xmouse;
   if(Math.abs(_loc2_) > 220)
   {
      if(speed < - _loc2_ / 20)
      {
         speed--;
         if(speed < - topSpeed)
         {
            speed = - topSpeed;
         }
      }
      if(speed > - _loc2_ / 20)
      {
         speed++;
         if(speed > topSpeed)
         {
            speed = topSpeed;
         }
      }
   }
   else
   {
      if(speed > 0)
      {
         speed--;
      }
      if(speed < 0)
      {
         speed++;
      }
   }
   this._x += speed;
   if(this._x > 40)
   {
      this._x = 40;
      speed = 0;
   }
   else if(this._x < -2135)
   {
      this._x = -2135;
      speed = 0;
   }
   if(currBlur < 1.5)
   {
      if(world._x < -325 && world._x > -615)
      {
         if(world.lighthouse._currentframe == 1)
         {
            world.lighthouse.play();
         }
      }
   }
};
var adjusting = false;
telescope.onEnterFrame = adjust;
telescope.knob.onPress = function()
{
   adjusting = true;
   this.gotoAndStop(1);
};
telescope.knob.onReleaseOutside = telescope.knob.onRelease = function()
{
   adjusting = false;
};
world.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
telescope.knob.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
world.lighthouse.onEnterFrame = function()
{
   if(flicker % 2 == 0)
   {
      this._alpha = Math.ceil(Math.random() * 45) + 65;
   }
   flicker++;
};
