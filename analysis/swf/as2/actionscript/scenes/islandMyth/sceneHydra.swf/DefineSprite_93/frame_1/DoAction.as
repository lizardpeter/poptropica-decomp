function init()
{
   char.setMask(charMask);
   this._xscale = this._yscale = 100 * scaleFactor;
}
function init2()
{
   var _loc2_ = char.avatar.checkItem(164);
   hydra.init(_loc2_);
   if(_loc2_ != true)
   {
      this.onEnterFrame = update;
   }
}
function update()
{
   if(char.hurting == false)
   {
      hydra.checkHits(char);
   }
}
function doWin()
{
   var _loc4_ = 0;
   var _loc3_ = hydra["h" + _loc4_];
   while(_loc3_ != null)
   {
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onPress = doClick;
      _loc4_ = _loc4_ + 1;
      _loc3_ = hydra["h" + _loc4_];
   }
   scaleTarget.targetFunction = getScale;
   delete this.onEnterFrame;
}
function doClick()
{
   char.clickClipTarget(scaleTarget);
}
function getScale()
{
   char._xscale = char.charScale;
   char.avatar.getItem(164);
   _root.pickedItem = 164;
   _root.popup("getcard.swf");
   var _loc3_ = 0;
   var _loc2_ = hydra["h" + _loc3_];
   while(_loc2_ != null)
   {
      delete _loc2_.onRollOver;
      delete _loc2_.onPress;
      _loc3_ = _loc3_ + 1;
      _loc2_ = hydra["h" + _loc3_];
   }
   delete scaleTarget.targetFunction;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function doBitmap()
{
   var _loc1_ = new flash.geom.Matrix(1,0,0,1,leftLimit / scaleFactor,upLimit / scaleFactor);
   _loc1_.scale(scaleFactor,scaleFactor);
   var _loc2_ = new flash.display.BitmapData(rightLimit + leftLimit,upLimit + downLimit,false,4294967295);
   _loc2_.draw(bgVector,_loc1_);
   bg.attachBitmap(_loc2_,1);
   bgVector._visible = false;
   bg._xscale = bg._yscale = 100 / scaleFactor;
   bg._x = (- leftLimit) / scaleFactor;
   bg._y = (- upLimit) / scaleFactor;
}
var useScalePan = true;
var scaleFactor = 0.65;
baseGround = 1200;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2350 * scaleFactor;
upLimit = 0;
downLimit = 1000 * scaleFactor;
roomName = "Hydra Cave";
roomNo = 283;
hasItems = false;
doBitmap();
_root.loadSceneChars(0);
