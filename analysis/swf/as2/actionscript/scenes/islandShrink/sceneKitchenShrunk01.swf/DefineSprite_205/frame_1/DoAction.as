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
   _root.convertToBitmap(toaster,true);
   var _loc3_ = char.avatar.FunBrain_so;
   control = this.attachMovie("Controller","control",this.getNextHighestDepth());
   control._visible = false;
   control.init(this);
   sinkPlatform.funcName = "groundHit";
   handle2._xscale = -100;
   initItems();
   initGrape();
   initExits();
}
function initExits()
{
   function exitGrape()
   {
      if(grape.isHeld == true)
      {
         grape.doDrop();
      }
   }
   trashExit.desc = ["TrashCan",555,184];
   trashExit.angle = 90;
   trashExit.scale = -100;
   trashExit.labelText = "ENTER";
   trashExit._alpha = 0;
   topRightExit.desc = ["KitchenShrunk02",50,1056];
   topRightExit.angle = 0;
   topRightExit.scale = -100;
   topRightExit.labelText = "GO RIGHT";
   topRightExit._alpha = 0;
   botRightExit.desc = ["KitchenShrunk02",50,1497];
   botRightExit.angle = 0;
   botRightExit.scale = -100;
   botRightExit.labelText = "GO RIGHT";
   botRightExit._alpha = 0;
   leftExit.desc = ["LivingRoomShrunk",4330,1790];
   leftExit.angle = 0;
   leftExit.scale = 100;
   leftExit.labelText = "GO LEFT";
   leftExit._alpha = 0;
   trashExit.onPress = leftExit.onPress = exitGrape;
}
function init2()
{
   control.doEnable();
}
function initGrape()
{
   var _loc1_ = char.avatar.FunBrain_so;
   var _loc2_;
   if(_loc1_.data.shrinkHasGrape == true)
   {
      grape.doCarry();
      _loc1_.data.shrinkGrapeScene = "Kitchen01";
   }
   else
   {
      _loc2_ = _loc1_.data.shrinkGrapeScene;
      if(_loc2_ == "Kitchen01")
      {
         if(_loc1_.data.shrinkGrapeX != null)
         {
            grape.moveTo(_loc1_.data.shrinkGrapeX,_loc1_.data.shrinkGrapeY);
         }
      }
      else
      {
         grape._visible = false;
         grape.doDisable();
      }
   }
}
function initItems()
{
   setItem(screwdriver,screwdriverNum);
   setItem(remote,remoteNum);
   if(remote._visible == true)
   {
      setDispenserPlatform();
   }
}
function setDispenserPlatform()
{
   dispenserPlatform.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         delete this.onEnterFrame;
         panControl = new PanControl(this._parent);
         panControl.onPanEnd = doPanEnd;
         panControl.waitPan(remote,60,remote);
      }
   };
}
function doPanEnd()
{
   _root.manualSay(char,"There\'s a remote on the\nfridge! But I\'ll need to find\nanother way up.");
   delete PanControl;
}
function setItem(mc, item_id)
{
   if(char.avatar.checkItem(item_id) == true)
   {
      mc._visible = false;
      return undefined;
   }
   mc.funcName = "itemHit";
   mc.item = item_id;
   mc.id = "hit";
   mc.hit = mc;
   mc.onRollOver = _root.useArrow;
   mc.onRelease = function()
   {
      char.clickClipTarget(this);
   };
}
baseGround = 1715;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Kitchen Shrunk Left";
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
loadCar();
_root.makeBackground();
_root.loadSceneChars(0);
var panControl;
var control;
