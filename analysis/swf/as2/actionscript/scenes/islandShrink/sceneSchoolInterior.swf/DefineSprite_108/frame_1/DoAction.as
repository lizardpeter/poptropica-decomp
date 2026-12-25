function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car",getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   fountain0.onPress = startFountain;
   fountain0.onRelease = fountain0.onReleaseOutside = stopFountain;
   fountain0.onRollOver = _root.useArrow;
   fountain1.onPress = startFountain;
   fountain1.onRelease = fountain1.onReleaseOutside = stopFountain;
   fountain1.onRollOver = _root.useArrow;
}
function init2()
{
}
function startFountain()
{
   this.onEnterFrame = makeDrop;
}
function makeDrop()
{
   switch(this)
   {
      case fountain0:
         f0.makeDrop(100);
         break;
      case fountain1:
         f1.makeDrop(80);
      default:
         return;
   }
}
function stopFountain()
{
   delete this.onEnterFrame;
}
baseGround = 468;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "School Interior";
roomNo = 468;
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
