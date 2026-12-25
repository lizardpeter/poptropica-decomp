function init()
{
   radPerNum = 6.283185307179586 / LOCK_DIVISIONS;
   turnAmt = 0;
   spinner.onPress = grabSpinner;
   spinner.onRelease = spinner.onReleaseOutside = releaseSpinner;
   if(_root.camera.scene.char.avatar.checkEvent("wimpy_usedClassicalMusic"))
   {
      display.gotoAndStop("cd");
   }
}
function grabSpinner()
{
   lx = _root._xmouse - spinner._x;
   ly = _root._ymouse - spinner._y;
   lRadius = Math.sqrt(lx * lx + ly * ly);
   if(lRadius == 0)
   {
      lRadius = 1;
   }
   base.onEnterFrame = doUpdate;
}
function releaseSpinner()
{
   _root.camera.scene.setCDVolume(vol);
   delete base.onEnterFrame;
}
function doUpdate()
{
   var _loc3_ = _root._xmouse - spinner._x;
   var _loc2_ = _root._ymouse - spinner._y;
   if(_loc3_ == lx && _loc2_ == ly)
   {
      return undefined;
   }
   var _loc4_ = (_loc2_ * lx - _loc3_ * ly) / lRadius;
   var _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
   _loc4_ /= _loc5_;
   lRadius = _loc5_;
   turnAmt += DEG_PER_RAD * _loc4_;
   if(turnAmt > 360)
   {
      turnAmt -= 360;
   }
   else if(turnAmt < -360)
   {
      turnAmt += 360;
   }
   vol += DEG_PER_RAD * _loc4_;
   if(vol > 265)
   {
      vol = 265;
   }
   if(vol < 0)
   {
      vol = 0;
   }
   spinner._rotation = vol;
   lx = _loc3_;
   ly = _loc2_;
   volumeMask._xscale = 100 - vol / 265 * 100;
}
var DEG_PER_RAD = 57.29577951308232;
var RAD_PER_DEG = 0.017453292519943295;
var radPerNum;
var lx;
var ly;
var lRadius;
var vol = _root.camera.scene.getCDVolume();
_root.trc(100 - vol * 100);
volumeMask._xscale = 100 - vol * 100;
var vol = vol * 265;
spinner._rotation = vol;
var base = this;
var turnAmt;
var clockwise;
init();
display.fm1_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
display.fm1_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
display.fm2_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
display.fm2_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
display.fm3_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
display.fm3_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
display.fm4_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
display.fm4_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
display.fm5_btn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
display.fm5_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
spinner.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
spinner.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
_root.popupClose.btnClose.onRollOut = _root.popupClose.btnClose.onReleaseOutside = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
