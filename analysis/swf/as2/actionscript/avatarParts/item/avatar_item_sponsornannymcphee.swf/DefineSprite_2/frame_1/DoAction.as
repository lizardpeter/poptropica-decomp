function action()
{
   _parent._parent._parent.action("caneStamp");
}
function fire()
{
   showSparks();
}
function showSparks()
{
   explode(gCharScope._x,gCharScope._y);
   _global.setTimeout(mx.utils.Delegate.create(this,checkScene),500);
}
function checkScene()
{
   if(gScope.gIsNannyMcPhee && gScope.gGameStarted)
   {
      gScope.checkPigs();
   }
}
function explode(xTarget, yTarget)
{
   var _loc3_ = gScope.getNextHighestDepth();
   var _loc1_;
   var _loc4_ = new flash.filters.GlowFilter(16777215,1,20,20,1);
   var _loc2_ = 0;
   while(_loc2_ < 35)
   {
      _loc3_ = _loc3_ + 1;
      _loc1_ = gScope.createEmptyMovieClip("sparkle" + _loc3_,_loc3_);
      _loc1_.lineStyle(Utils.getRandomNumber(3,4),14084863,100);
      _loc1_.lineTo(1,1);
      _loc1_.filters = [_loc4_];
      _loc1_._x = xTarget;
      _loc1_._y = yTarget;
      _loc1_.velX = Math.random() * 8 - 4;
      _loc1_.initVelY = _loc1_.velY = Math.random() * -8 - 2;
      _loc1_.minAlpha = Utils.getRandomNumber(0,25);
      _loc1_.coolRate = Utils.getRandomNumber(1,4);
      _loc1_.maxY = gCharScope._y;
      _loc1_._alpha = Utils.getRandomNumber(100,300);
      _loc1_._rotation = Utils.getRandomNumber(0,359);
      _loc1_.onEnterFrame = updateSparkle;
      _loc2_ = _loc2_ + 1;
   }
}
function updateSparkle()
{
   this.velX *= 0.95;
   this.velY *= 0.95;
   this.velY += 0.45;
   this._x += this.velX;
   this._rotation += this.velX * 2;
   if(this.velY < 0 || this._y < this.maxY)
   {
      this._y += this.velY;
   }
   else
   {
      this.velY = this.initVelY * 0.35;
      this.initVelY = this.velY;
      this._y = this.maxY;
   }
   this._alpha -= this.coolRate;
   if(this._alpha <= this.minAlpha)
   {
      sparkle.filters = null;
      this.removeMovieClip();
   }
}
function removeEnterframe(clip)
{
   clip.onEnterFrame = null;
}
function removeClip(clip)
{
   clip.removeMovieClip();
}
var gCharScope = this._parent._parent._parent;
var gScope = gCharScope._parent;
var totalPuffs = 20;
var INIT_SMOKE_COLOR = 16777215;
var SMOKE_COLOR = 10066329;
var SMOKE_BASE_SIZE = 20;
var SMOKE_MAX_SIZE = 50;
var SMOKE_BASE_ALPHA = 100;
var SMOKE_LINE_SIZE = 0.25;
ColorShortcuts.init();
