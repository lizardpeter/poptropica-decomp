function init()
{
   redGlow._visible = greenGlow._visible = false;
   hideFlds();
   initBtns();
   curCode = [];
}
function doPress()
{
   curCode.unshift(this.id);
   var _loc3_ = curCode.length - 1;
   flds[_loc3_]._visible = true;
   var _loc2_ = _loc3_;
   while(_loc2_ >= 0)
   {
      flds[_loc2_].text = curCode[_loc2_];
      _loc2_ = _loc2_ - 1;
   }
   if(curCode.length == 4)
   {
      checkCode();
   }
}
function checkCode()
{
   disableBtns();
   var _loc3_ = false;
   var _loc2_ = 0;
   while(_loc2_ < correct.length)
   {
      if(curCode[_loc2_] != correct[_loc2_])
      {
         _loc3_ = true;
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   if(_loc3_)
   {
      blinkFlds();
   }
   else
   {
      greenGlow._visible = true;
      timer = 0;
      this.onEnterFrame = waitEnd;
   }
}
function blinkDone()
{
   redGlow._visible = false;
   curCode.length = 0;
   enableBtns();
}
function blinkFlds()
{
   redGlow._visible = true;
   timer = 0;
   this.onEnterFrame = waitBlink;
}
function waitBlink()
{
   if(timer++ > 40)
   {
      delete this.onEnterFrame;
      hideFlds();
      blinkDone();
   }
   else if(timer % 8 == 0)
   {
      if(flds[0]._visible == true)
      {
         hideFlds();
      }
      else
      {
         showFlds();
      }
   }
}
function waitEnd()
{
   if(timer++ == 30)
   {
      delete this.onEnterFrame;
      _root.camera.scene.vaultUnlocked();
   }
}
function hideFlds()
{
   var _loc1_ = flds.length - 1;
   while(_loc1_ >= 0)
   {
      flds[_loc1_]._visible = false;
      _loc1_ = _loc1_ - 1;
   }
}
function showFlds()
{
   var _loc1_ = flds.length - 1;
   while(_loc1_ >= 0)
   {
      flds[_loc1_]._visible = true;
      _loc1_ = _loc1_ - 1;
   }
}
function disableBtns()
{
   var _loc1_ = 0;
   while(_loc1_ < btns.length)
   {
      delete btns[_loc1_].onRelease;
      delete btns[_loc1_].onRollOver;
      _loc1_ = _loc1_ + 1;
   }
}
function enableBtns()
{
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ < btns.length)
   {
      _loc3_ = btns[_loc2_];
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = doPress;
      _loc2_ = _loc2_ + 1;
   }
}
function initBtns()
{
   var _loc4_ = 0;
   var _loc3_ = this["btn" + _loc4_];
   btns = [];
   while(_loc3_ != null)
   {
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = doPress;
      _loc3_.id = _loc4_;
      btns.push(_loc3_);
      _loc4_ = _loc4_ + 1;
      _loc3_ = this["btn" + _loc4_];
   }
}
var btns;
var correct = [3,2,7,6];
var curCode;
var flds = [fld0,fld1,fld2,fld3];
var timer;
init();
