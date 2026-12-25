function waitJump()
{
   if(frogClip._currentframe == frogClip._totalframes)
   {
      this._x += -2.3 * this._xscale;
      this.gotoAndStop(LAND);
      this.onEnterFrame = waitLand;
   }
}
function waitLand()
{
   if(frogClip._currentframe == frogClip._totalframes)
   {
      doIdle();
   }
}
function waitIdle()
{
   var _loc2_ = Math.random();
   if(_loc2_ > 0.05)
   {
      return undefined;
   }
   delete frogClip.onRelease;
   delete frogClip.onPress;
   if(_loc2_ > 0.045)
   {
      if(this._x < 0)
      {
         this._xscale = -100;
      }
      else if(this._x > 510)
      {
         this._xscale = 100;
      }
      else if(Math.random() < 0.5)
      {
         this._xscale = -100;
      }
      else
      {
         this._xscale = 100;
      }
      this.onEnterFrame = waitJump;
      this.gotoAndStop(JUMP);
   }
   else if(_loc2_ < 0.01)
   {
      this.onEnterFrame = waitCroak;
      this.gotoAndStop(CROAK);
   }
}
function waitCroak()
{
   if(frogClip._currentframe == frogClip._totalframes)
   {
      if(Math.random() < 0.6)
      {
         doIdle();
      }
   }
}
function doIdle()
{
   this.gotoAndStop(IDLE);
   this.onEnterFrame = waitIdle;
   frogClip.onPress = doPress;
   frogClip.onRelease = doRelease;
}
function doPress()
{
   this.gotoAndStop(2);
}
function doRelease()
{
   this.gotoAndStop(1);
}
var IDLE = 2;
var JUMP = 3;
var LAND = 4;
var CROAK = 5;
this.onEnterFrame = waitIdle;
gotoAndStop(2);
