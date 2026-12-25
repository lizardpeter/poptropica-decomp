function init()
{
   initBones();
}
function doClick()
{
   if(this.vis._alpha > REMOVED)
   {
      this.onEnterFrame = fadeOut;
   }
   else
   {
      this.onEnterFrame = fadeIn;
   }
}
function checkWin()
{
   var _loc1_ = bones.length - 1;
   while(_loc1_ >= 0)
   {
      if(bones[_loc1_].vis._alpha < 100)
      {
         return undefined;
      }
      _loc1_ = _loc1_ - 1;
   }
   _loc1_ = waste.length - 1;
   while(_loc1_ >= 0)
   {
      if(waste[_loc1_].vis._alpha > 0)
      {
         return undefined;
      }
      _loc1_ = _loc1_ - 1;
   }
   doWin();
}
function fadeOut()
{
   this.vis._alpha -= 14;
   if(this.vis._alpha <= REMOVED)
   {
      delete this.onEnterFrame;
      this.vis._alpha = REMOVED;
      checkWin();
   }
}
function fadeIn()
{
   this.vis._alpha += 14;
   if(this.vis._alpha >= 100)
   {
      delete this.onEnterFrame;
      this.vis._alpha = 100;
      checkWin();
   }
}
function doWin()
{
   var t = 0;
   this.onEnterFrame = function()
   {
      if(t++ > 20)
      {
         delete this.onEnterFrame;
         _root.camera.scene.winBones();
      }
   };
}
function initBones()
{
   var _loc3_ = 0;
   var _loc2_ = this["b" + _loc3_];
   bones = new Array();
   while(_loc2_ != null)
   {
      bones[_loc3_] = _loc2_;
      _loc2_.onRelease = doClick;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["b" + _loc3_];
   }
   _loc3_ = 0;
   _loc2_ = this["n" + _loc3_];
   waste = new Array();
   while(_loc2_ != null)
   {
      waste[_loc3_] = _loc2_;
      _loc2_.onRelease = doClick;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["n" + _loc3_];
   }
}
var REMOVED = 0;
var bones;
var waste;
init();
