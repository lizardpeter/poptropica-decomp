function init()
{
   radPerNum = 6.283185307179586 / LOCK_DIVISIONS;
   degPerNum = (- DEG_PER_RAD) * radPerNum;
   initCombination();
   initNumbers();
   initDisplays();
   turnAmt = 0;
   omega = 0;
   spinner.onPress = grabSpinner;
   spinner.onRelease = spinner.onReleaseOutside = releaseSpinner;
   spinArrow.fade = 0;
   spinArrow.omega = -10;
   spinArrow._xscale *= -1;
   spinArrow.onEnterFrame = doSpin;
}
function doSpin()
{
   this._rotation += this.omega;
   this._alpha += this.fade;
   if(this._alpha <= 0)
   {
      this._alpha = 0;
   }
   else if(this._alpha >= 100)
   {
      this._alpha = 100;
   }
}
function grabSpinner()
{
   lx = _root._xmouse - spinner._x;
   ly = _root._ymouse - spinner._y;
   omega = 0;
   lRadius = Math.sqrt(lx * lx + ly * ly);
   if(lRadius == 0)
   {
      lRadius = 1;
   }
   base.onEnterFrame = doUpdate;
}
function releaseSpinner()
{
   spinArrow.fade = 8;
   delete base.onEnterFrame;
   testCombo();
}
function doUpdate()
{
   var _loc4_ = _root._xmouse - spinner._x;
   var _loc3_ = _root._ymouse - spinner._y;
   if(Math.abs(omega) < 1)
   {
      testCombo();
   }
   else if(Math.abs(omega) > 2)
   {
      spinArrow.fade = -2;
   }
   if(_loc4_ == lx && _loc3_ == ly)
   {
      omega = 0;
      return undefined;
   }
   var _loc5_ = (_loc3_ * lx - _loc4_ * ly) / lRadius;
   var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc2_ == 0)
   {
      return undefined;
   }
   if(Math.abs(_loc2_) < 40)
   {
      _loc4_ *= 40 / _loc2_;
      _loc3_ *= 40 / _loc2_;
      d = _loc2_;
   }
   _loc5_ *= DEG_PER_RAD / _loc2_;
   lRadius = _loc2_;
   turnAmt += _loc5_;
   if(turnAmt > 360)
   {
      turnAmt -= 360;
   }
   else if(turnAmt < -360)
   {
      turnAmt += 360;
   }
   spinner._rotation += _loc5_;
   omega = _loc5_;
   setDisplay(spinner._rotation);
   lx = _loc4_;
   ly = _loc3_;
}
function testCombo()
{
   if(clockwise == true && turnAmt < 0 || clockwise == false && turnAmt > 0)
   {
      return undefined;
   }
   var _loc2_ = spinner._rotation;
   if(_loc2_ > 0)
   {
      _loc2_ -= 360;
   }
   if(curGoal == curNum)
   {
      turnAmt = 0;
      clockwise = !clockwise;
      spinArrow._xscale *= -1;
      spinArrow.omega *= -1;
      spinArrow.fade = 8;
      curDisplay.fld.textColor = 14483456;
      curIndex++;
      if(curIndex < correctCombo.length)
      {
         curGoal = correctCombo[curIndex].toString();
         curDisplay = this["display" + curIndex];
      }
      else
      {
         doWin();
      }
   }
}
function setDisplay(angle)
{
   curNum = Math.round((angle - 360) % 360 / degPerNum);
   if(s < 10)
   {
      curDisplay.fld.text = "0" + curNum;
   }
   else
   {
      curDisplay.fld.text = curNum;
   }
}
function doWin()
{
   spinArrow._visible = false;
   delete spinArrow.onEnterFrame;
   this.slider = lock.slider;
   this.slider.dropGoal = 520;
   delete spinner.onPress;
   delete spinner.onRelease;
   delete spinner.onReleaseOutside;
   this.onEnterFrame = slideLock;
}
function slideLock()
{
   var _loc3_ = (slider.dropGoal - slider._y) / 8;
   slider._y += _loc3_;
   spinner._y += _loc3_;
   if(Math.abs(slider._y - slider.dropGoal) < 1)
   {
      delete this.onEnterFrame;
      _root.camera.scene.rightCombo();
   }
}
function initDisplays()
{
   var _loc3_;
   var _loc2_ = correctCombo.length - 1;
   while(_loc2_ >= 0)
   {
      _loc3_ = this["display" + _loc2_];
      _loc3_.fld.text = "00";
      _loc2_ = _loc2_ - 1;
   }
   curDisplay = _loc3_;
}
function initCombination()
{
   curIndex = 0;
   curGoal = correctCombo[curIndex].toString();
   curNum = 0;
   clockwise = false;
}
function initNumbers()
{
   var _loc4_ = Math.floor(LOCK_DIVISIONS / TEXT_DIVISIONS);
   var _loc5_ = radPerNum * _loc4_;
   var _loc1_ = 0;
   var _loc3_ = 0;
   var _loc6_;
   var _loc2_ = 0;
   while(_loc2_ < TEXT_DIVISIONS)
   {
      _loc6_ = makeText(TEXT_RADIUS * Math.sin(_loc1_),(- TEXT_RADIUS) * Math.cos(_loc1_),DEG_PER_RAD * _loc1_,_loc3_.toString());
      _loc3_ += _loc4_;
      _loc1_ += _loc5_;
      _loc2_ = _loc2_ + 1;
   }
}
function makeText(x, y, angle, txt)
{
   var _loc2_ = spinner.getNextHighestDepth();
   var _loc1_ = spinner.attachMovie("NumClip","num" + _loc2_,_loc2_);
   _loc1_._x = x;
   _loc1_._y = y;
   _loc1_._rotation = angle;
   _loc1_.tf.text = txt;
   return _loc1_;
}
var DEG_PER_RAD = 57.29577951308232;
var RAD_PER_DEG = 0.017453292519943295;
var LOCK_DIVISIONS = 40;
var TEXT_DIVISIONS = 8;
var TEXT_RADIUS = 68;
var radPerNum;
var degPerNum;
var correctCombo = [9,37,15];
var curIndex;
var curGoal;
var curNum;
var lx;
var ly;
var lRadius;
var base = this;
var turnAmt;
var clockwise;
var omega;
var curDisplay;
init();
