function init()
{
   fades = new Array();
   round = 1;
   doRound();
   clickMask.onRelease = clickMask.onPress = emptyFunc;
   this.onEnterFrame = doFades;
}
function emptyFunc()
{
}
function doFades()
{
   var _loc2_ = undefined;
   for(var _loc1_ = fades.length - 1; _loc1_ >= 0; _loc1_--)
   {
      _loc2_ = fades[_loc1_];
      _loc2_._alpha += 5;
      if(_loc2_._alpha >= 100)
      {
         mySplice(fades, _loc1_);
         if(fades.length == 0 && fields.length == 0)
         {
            doEndRound();
         }
      }
   }
}
function initFlds(mc)
{
   fields = new Array();
   var _loc1_ = undefined;
   for(var _loc3_ in mc)
   {
      if(mc[_loc3_] instanceof TextField)
      {
         _loc1_ = mc[_loc3_];
         _loc1_._alpha = 0;
         fields.push(_loc1_);
      }
   }
}
function doEndRound()
{
   clickMask._visible = true;
   statue.t = 0;
   statue.onEnterFrame = rumble;
}
function doRound()
{
   if(round > answer._totalframes)
   {
      _root.camera.scene.doGameWin();
      return;
   }
   clickMask._visible = false;
   statue.gotoAndStop(round);
   answer.gotoAndStop(round);
   misses = 0;
   for(var _loc3_ = 0; _loc3_ < 3; _loc3_++)
   {
      this["miss" + _loc3_].gotoAndStop(1);
   }
   round++;
   initFlds(answer);
   initBtns();
}
function initBtns()
{
   var _loc3_ = "A".charCodeAt(0);
   var _loc5_ = "Z".charCodeAt(0);
   var _loc4_ = undefined;
   var _loc2_ = undefined;
   do
   {
      _loc4_ = String.fromCharCode(_loc3_);
      _loc2_ = this["btn" + _loc4_];
      _loc2_.char = _loc4_;
      _loc2_.onRelease = checkLetter;
      _loc2_.gotoAndStop(1);
      _loc3_++;
   }
   while(_loc3_ <= _loc5_);
}
function checkLetter()
{
   var _loc4_ = 0;
   var _loc3_ = undefined;
   for(var _loc2_ = fields.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc3_ = fields[_loc2_];
      if(_loc3_.text.charAt(0) == this.char)
      {
         _loc4_++;
         fades.push(_loc3_);
         mySplice(fields, _loc2_);
      }
   }
   btn.gotoAndStop(1);
   this.gotoAndStop(2);
   delete this.onRelease;
   if(_loc4_ == 0)
   {
      doMiss(this);
   }
}
function doMiss(btn)
{
   this["miss" + misses].nextFrame();
   misses++;
   if(misses == 3)
   {
      _root.camera.scene.doGameLose();
   }
}
function rumble()
{
   this._x += -2 + 4 * Math.random();
   this._y += -1 + 2 * Math.random();
   if(this._y < ysave)
   {
      this._y = ysave;
   }
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ <= 0; _loc3_++)
   {
      _loc2_ = this._parent.attachMovie("Dust", "d" + objCount, objCount++);
      _loc2_._x = 490 + 140 * Math.random();
      _loc2_._y = DUST_Y;
      _loc2_._xscale = _loc2_._yscale = 80 + 40 * Math.random();
      _loc2_._alpha = 60 + 20 * Math.random();
      _loc2_.onEnterFrame = fadeOut;
   }
   this.t++;
   if(this.t >= 20)
   {
      this.onEnterFrame = doDrop;
   }
}
function doDrop()
{
   this._y += 20;
   if(this._y > 480 + statue._height)
   {
      this._x = xsave;
      doRound();
      if(round <= this._totalframes)
      {
         this.onEnterFrame = doRise;
      }
   }
}
function doRise()
{
   this._y -= 20;
   if(this._y <= ysave)
   {
      this._y = ysave;
      delete this.onEnterFrame;
      for(_loc2_ = 0; _loc2_ < 8; _loc2_++)
      {
         d = this._parent.attachMovie("Dust", "d" + objCount, objCount++);
         d._x = 500 + 100 * Math.random();
         d._y = DUST_Y;
         d.vx = (d._x - 550) / 6;
         d.vy = -2 + 4 * Math.random();
         d._xscale = d._yscale = 80 + 40 * Math.random();
         d._alpha = 60 + 20 * Math.random();
         d.onEnterFrame = fadeOut;
      }
   }
}
function fadeOut()
{
   this._xscale = this._yscale += 2;
   this._alpha -= 2;
   if(this.vx != null)
   {
      this.vx *= 0.94;
      this.vy *= 0.94;
      this._x += this.vx;
      this._y += this.vy;
   }
   else
   {
      this._x += -2 + 4 * Math.random();
      this._y += -2 + 4 * Math.random();
   }
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function mySplice(a, i)
{
   a[i] = a[a.length - 1];
   a.length -= 1;
}
var DUST_Y = 391;
var fields;
var fades;
var misses = 0;
var round;
var ysave = statue._y;
var xsave = statue._x;
var objCount = 0;
init();
