function init()
{
   var _loc3_ = new flash.display.BitmapData(mgVector._width, mgVector._height, true, 0);
   var _loc2_ = this.createEmptyMovieClip("midground", this.getNextHighestDepth());
   _loc2_._x = mgVector._x;
   _loc2_._y = mgVector._y;
   _loc3_.draw(mgVector);
   _loc2_.attachBitmap(_loc3_, 1);
   _loc2_.swapDepths(mgVector);
   mgVector._visible = false;
   myExit.desc = ["RockRidge", 823, 2120];
   myExit.angle = 90;
   myExit.labelText = "GO UP";
   myExit._alpha = 0;
}
function init2()
{
   t = 0;
   cowTail.omega = 2;
   cowTail._rotation = 10 * Math.random();
   cowTail.onEnterFrame = doTail;
   this.onEnterFrame = doCow;
}
function doTail()
{
   this._rotation += this.omega;
   this.tip._rotation -= this.omega;
   this.tip._rotation += (this._rotation - this.tip._rotation) / 4;
   this.omega += -this._rotation / 10;
   this.omega *= 0.9;
   if(Math.abs(this._rotation) < 2 && Math.random() < 0.02)
   {
      this.omega = 8 + 8 * Math.random();
      if(Math.random() < 0.5)
      {
         this.omega = -this.omega;
      }
   }
}
function doCow()
{
   t++;
   if(t % 150 == 0)
   {
      cowHead.eyelid1.play();
      cowHead.eyelid2.play();
   }
   cowHead._rotation = 10 * Math.cos(t / 20);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1576;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Rock Ridge Mine3";
roomNo = 403;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var t;
