function init()
{
   eyer._rotation = -45;
   eyel._rotation = -145;
   eyebrowr._rotation = -150;
   eyebrowl._rotation = -30;
   hornr._rotation = 40;
   hornl._rotation = 140;
   tongue._y = 68;
   jaw._y = 170;
   eyer_c = false;
   eyel_c = false;
   eyebrowr_c = false;
   eyebrowl_c = true;
   hornr_c = false;
   hornl_c = false;
   tongue_c = false;
   jaw_c = false;
}
function reset()
{
   eyer.dr = 145;
   eyer.onEnterFrame = snapRotate;
   eyel.dr = 45;
   eyel.onEnterFrame = snapRotate;
   eyebrowr.dr = -150;
   eyebrowr.onEnterFrame = snapRotate;
   eyebrowl.dr = -30;
   eyebrowl.onEnterFrame = snapRotate;
   hornr.dr = 40;
   hornr.onEnterFrame = snapRotate;
   hornl.dr = 140;
   hornl.onEnterFrame = snapRotate;
   tongue.dy = 68;
   tongue.onEnterFrame = snapSlide;
   jaw.dy = 170;
   jaw.onEnterFrame = snapSlide;
}
function moveObj()
{
   mex = _root._xmouse;
   mey = _root._ymouse;
   this._rotation = Math.atan2(mey - this._y, mex - this._x) * 180 / 3.141592653589793 + offset;
}
function snapRotate()
{
   var _loc2_ = this._rotation;
   var _loc3_ = undefined;
   if(Math.abs(this.dr - _loc2_) > 180)
   {
      if(_loc2_ < 0)
      {
         _loc3_ = 180 - _loc2_ + (180 + this.dr);
      }
      else
      {
         _loc3_ = 180 - this.dr + (180 + _loc2_);
      }
      _loc2_ -= _loc3_ / this.ds * 2;
   }
   else
   {
      _loc2_ += (this.dr - _loc2_) / this.ds;
   }
   if(_loc2_ > 180)
   {
      _loc2_ = -180 + (_loc2_ - 180);
   }
   if(_loc2_ < -180)
   {
      _loc2_ = 180 - (_loc2_ + 180);
   }
   if(Math.abs(_loc2_ - this.dr) < 3)
   {
      this._rotation = this.dr;
      delete this.onEnterFrame;
   }
   else
   {
      this._rotation = _loc2_;
   }
}
function snapSlide()
{
   var _loc2_ = this._y;
   _loc2_ += (this.dy - _loc2_) / this.ds;
   if(Math.abs(_loc2_ - this.dy) < 3)
   {
      this._y = this.dy;
      delete this.onEnterFrame;
   }
   else
   {
      this._y = _loc2_;
   }
}
var msx;
var msy;
var mex;
var mey;
var msr;
var eyer_c;
var eyel_c;
var eyebrowr_c;
var eyebrowl_c;
var hornr_c;
var hornl_c;
var tongue_c;
var jaw_c;
for(i = 1; i <= 6; i++)
{
   eventName = "cf_gotPiece" + i;
   if(!_root.camera.scene.char.avatar.checkEvent(eventName))
   {
      paper._visible = false;
   }
}
init();
finish.onRelease = function()
{
   if(!paper._visible)
   {
      _root.manualSay(_root.char, "Playing with the device\nis pointless until I\nfigure out what\nit's supposed to do.");
      _root.popupBack.btnClose.onRelease();
   }
   else if(eyer_c && eyel_c && eyebrowr_c && eyebrowl_c && hornr_c && hornl_c && tongue_c && jaw_c)
   {
      _root.camera.scene.openVault();
      _root.popupBack.btnClose.onRelease();
   }
   else
   {
      init();
   }
};
eyer.onPress = eyel.onPress = function()
{
   msx = _root._xmouse;
   msy = _root._ymouse;
   dx = msx - this._x;
   dy = msy - this._y;
   dist = Math.sqrt(dx * dx + dy * dy);
   msr = Math.atan2(dy, dx) * 180 / 3.141592653589793;
   if(Math.abs(msr - this._rotation) > 10)
   {
      offset = 180;
   }
   else
   {
      offset = 0;
   }
   if(dist > 5)
   {
      this.onEnterFrame = moveObj;
   }
};
eyebrowr.onPress = eyebrowl.onPress = hornr.onPress = hornl.onPress = function()
{
   msx = _root._xmouse;
   msy = _root._ymouse;
   dx = msx - this._x;
   dy = msy - this._y;
   dist = Math.sqrt(dx * dx + dy * dy);
   msr = Math.atan2(dy, dx) * 180 / 3.141592653589793;
   if(Math.abs(msr - this._rotation) > 20)
   {
   }
   else
   {
      offset = 0;
   }
   if(dist > 10)
   {
      this.onEnterFrame = moveObj;
   }
};
eyel.onRelease = eyel.onReleaseOutside = function()
{
   var _loc2_ = this._rotation;
   if(_loc2_ >= 0 && _loc2_ < 90)
   {
      this.dr = 45;
   }
   else if(_loc2_ >= 90 && _loc2_ <= 180)
   {
      this.dr = 135;
   }
   else if(_loc2_ < 0 && _loc2_ > -90)
   {
      this.dr = -45;
   }
   else if(_loc2_ <= -90 && _loc2_ >= -180)
   {
      this.dr = -135;
   }
   if(this.dr == -45)
   {
      eyel_c = true;
   }
   else
   {
      eyel_c = false;
   }
   this.ds = 1.2;
   this.onEnterFrame = snapRotate;
};
eyer.onRelease = eyer.onReleaseOutside = function()
{
   var _loc2_ = this._rotation;
   if(_loc2_ >= 0 && _loc2_ < 90)
   {
      this.dr = 45;
   }
   else if(_loc2_ >= 90 && _loc2_ <= 180)
   {
      this.dr = 135;
   }
   else if(_loc2_ < 0 && _loc2_ > -90)
   {
      this.dr = -45;
   }
   else if(_loc2_ <= -90 && _loc2_ >= -180)
   {
      this.dr = -135;
   }
   if(this.dr == 135)
   {
      eyer_c = true;
   }
   else
   {
      eyer_c = false;
   }
   this.ds = 1.2;
   this.onEnterFrame = snapRotate;
};
eyebrowr.onRelease = eyebrowr.onReleaseOutside = function()
{
   var _loc2_ = this._rotation;
   if(_loc2_ <= 180 && _loc2_ > 35)
   {
      this.dr = 170;
   }
   else if(_loc2_ <= -155 && _loc2_ >= -180)
   {
      this.dr = -170;
   }
   else if(_loc2_ > -155 || _loc2_ < 35)
   {
      this.dr = -150;
   }
   if(this.dr == 170)
   {
      eyebrowr_c = true;
   }
   else
   {
      eyebrowr_c = false;
   }
   this.ds = 2;
   this.onEnterFrame = snapRotate;
};
eyebrowl.onRelease = eyebrowl.onReleaseOutside = function()
{
   var _loc2_ = this._rotation;
   if(_loc2_ >= 0 && _loc2_ < 145)
   {
      this.dr = 10;
   }
   else if(_loc2_ >= -25 && _loc2_ <= 0)
   {
      this.dr = -10;
   }
   else if(_loc2_ < -25 || _loc2_ > 0)
   {
      this.dr = -30;
   }
   if(this.dr == -30)
   {
      eyebrowl_c = true;
   }
   else
   {
      eyebrowl_c = false;
   }
   this.ds = 2;
   this.onEnterFrame = snapRotate;
};
hornr.onRelease = hornr.onReleaseOutside = function()
{
   var _loc2_ = this._rotation;
   if(_loc2_ >= -180 && _loc2_ < -35)
   {
      this.dr = -60;
   }
   else if(_loc2_ < 180 && _loc2_ >= 15)
   {
      this.dr = 40;
   }
   else if(_loc2_ >= -35 || _loc2_ < 15)
   {
      this.dr = -10;
   }
   if(this.dr == -60)
   {
      hornr_c = true;
   }
   else
   {
      hornr_c = false;
   }
   this.ds = 4;
   this.onEnterFrame = snapRotate;
};
hornl.onRelease = hornl.onReleaseOutside = function()
{
   var _loc2_ = this._rotation;
   if(_loc2_ >= 0 && _loc2_ < 165)
   {
      this.dr = 140;
   }
   else if(_loc2_ < 0 && _loc2_ >= -145)
   {
      this.dr = -120;
   }
   else if(_loc2_ >= 165 || _loc2_ < 145)
   {
      this.dr = -170;
   }
   if(this.dr == -170)
   {
      hornl_c = true;
   }
   else
   {
      hornl_c = false;
   }
   this.ds = 4;
   this.onEnterFrame = snapRotate;
};
tongue.onPress = function()
{
   startDrag(this, 0, 284, 68, 284, 200.6);
};
jaw.onPress = function()
{
   startDrag(this, 0, 257.9, 170, 257.9, 250);
};
tongue.onRelease = tongue.onReleaseOutside = function()
{
   this.stopDrag();
   var _loc2_ = this._y;
   if(_loc2_ >= 165 && _loc2_ <= 200)
   {
      this.dy = 200;
   }
   else if(_loc2_ > 90 && _loc2_ < 165)
   {
      this.dy = 130;
   }
   else if(_loc2_ >= 50 && _loc2_ <= 90)
   {
      this.dy = 68;
   }
   if(this.dy == 200)
   {
      tongue_c = true;
   }
   else
   {
      tongue_c = false;
   }
   this.ds = 4;
   this.onEnterFrame = snapSlide;
};
jaw.onRelease = jaw.onReleaseOutside = function()
{
   this.stopDrag();
   var _loc2_ = this._y;
   if(_loc2_ >= 238 && _loc2_ <= 250)
   {
      this.dy = 250;
   }
   else if(_loc2_ > 190 && _loc2_ < 238)
   {
      this.dy = 218;
   }
   else if(_loc2_ >= 170 && _loc2_ <= 190)
   {
      this.dy = 170;
   }
   if(this.dy == 218)
   {
      jaw_c = true;
   }
   else
   {
      jaw_c = false;
   }
   this.ds = 4;
   this.onEnterFrame = snapSlide;
};
