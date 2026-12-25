function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car", getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function init()
{
   trashGame.init(this);
   if(char.avatar.checkItem(diaryPageNum) == true)
   {
      diaryPage._visible = false;
   }
   else
   {
      diaryPage.id = "hit";
      diaryPage.funcName = "itemHit";
      diaryPage.item = diaryPageNum;
      diaryPage.hit = diaryPage;
   }
   exitClick.desc = ["KitchenShrunk01", 2530, 1360];
   exitClick.angle = 360;
   exitClick.scale = 100;
   exitClick.labelText = "LEAVE TRASH";
   exitClick._alpha = 0;
   exitClick2.desc = ["KitchenShrunk01", 2530, 1360];
   exitClick2.angle = 360;
   exitClick2.scale = 100;
   exitClick2.labelText = "LEAVE TRASH";
   exitClick2._alpha = 0;
}
function init2()
{
   if(char.avatar.checkItem(diaryPageNum) != true)
   {
      _root.takeClick._visible = true;
      panChar = diaryPage;
      this.onEnterFrame = waitPan;
   }
}
function waitPan()
{
   var _loc4_ = 0;
   var _loc3_ = 0;
   if(_root.camera._x < 0 && -_root.camera._x + 640 < rightLimit)
   {
      _loc4_ = diaryPage._x - (-_root.camera._x + 320);
   }
   if(_root.camera._y < 0 && -_root.camera._y + 480 < downLimit)
   {
      _loc3_ = diaryPage._y - (-_root.camera._y + 240);
   }
   if(Math.abs(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 300)
   {
      t = 0;
      this.onEnterFrame = doWait;
   }
}
function doWait()
{
   if(++t > 30)
   {
      delete this.onEnterFrame;
      this.panChar = char;
      _root.takeClick._visible = false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = trashGame._y + trashGame._height;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Shrunk Trash Can";
roomNo = 474;
morseKeyNum = 320;
thumbDriveNum = 321;
diaryPageNum = 322;
blankPaperNum = 323;
screwdriverNum = 324;
remoteNum = 325;
diaryKeyNum = 326;
pencilNum = 327;
shoeBoxNum = 328;
batteryNum = 329;
medalNum = 1020;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var leftArrow;
var rightArrow;
var t = 0;
var eyeClip = _root.createEmptyMovieClip("eyeInterface", _root.getNextHighestDepth());
eyeClip.loadMovie("scenes/islandShrink/assets/eye.swf");
