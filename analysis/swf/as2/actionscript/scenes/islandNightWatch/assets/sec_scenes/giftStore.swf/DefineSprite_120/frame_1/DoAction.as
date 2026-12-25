function initLamp(iL)
{
   iLamp = iL;
   glowMC.gotoAndStop(iL);
   lampMC.gotoAndStop(iL);
   trace("initLamp!");
   var _loc1_;
   var _loc2_;
   if(!bInitialized)
   {
      _loc1_ = 0;
      while(_loc1_ < numGlobs)
      {
         _loc2_ = Math.ceil(Math.random() * 4);
         aGlobs[_loc1_] = globHolderMC.attachMovie("glob" + _loc2_,"g" + _loc1_,_loc1_);
         aGlobs[_loc1_].bMovingUp = Math.random() <= 0.3 ? false : true;
         aGlobs[_loc1_].ySpeed = minSpeed + Math.random() * (maxSpeed - minSpeed);
         aGlobs[_loc1_]._xscale = aGlobs[_loc1_]._yscale = minScale + Math.random() * (maxScale - minScale);
         aGlobs[_loc1_]._x = columnWidth / 2 - Math.random() * columnWidth;
         aGlobs[_loc1_]._y = aGlobs[_loc1_].bMovingUp != true ? endToCenterDistance + aGlobs[_loc1_]._height : - endToCenterDistance - aGlobs[_loc1_]._height;
         aGlobs[_loc1_].onEnterFrame = updateGlob;
         _loc1_ = _loc1_ + 1;
      }
      bInitialized = true;
   }
   colorTrans.rgb = aColors[iLamp - 1];
   var _loc3_ = new flash.geom.Transform(globHolderMC);
   _loc3_.colorTransform = colorTrans;
}
function updateGlob()
{
   this._y += this.bMovingUp != true ? this.ySpeed : - this.ySpeed;
   if(this._y < - endToCenterDistance - this._height - 5 || this._y > endToCenterDistance + this._height + 5)
   {
      this.bMovingUp = !this.bMovingUp;
      this.ySpeed = minSpeed + Math.random() * (maxSpeed - minSpeed);
      this._x = columnWidth / 2 - Math.random() * columnWidth;
      this._xscale = this._yscale = minScale + Math.random() * (maxScale - minScale);
      this._y += this.bMovingUp != true ? 5 : -5;
   }
}
stop();
var bInitialized = false;
var iLamp = 1;
var numGlobs = 12;
var maxScale = 50;
var minScale = 30;
var maxSpeed = 0.2;
var minSpeed = 0.05;
var endToCenterDistance = 25;
var columnWidth = 16;
var aGlobs = new Array();
var aColors = [3407871,10092288,16758015];
var colorTrans = new flash.geom.ColorTransform();
hitMC.onRollOver = _root.useArrow;
hitMC.onRelease = function()
{
   iLamp = iLamp >= 3 ? 1 : iLamp + 1;
   initLamp(iLamp);
};
