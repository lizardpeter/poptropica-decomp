function initTrainData()
{
   var _loc3_ = char.avatar.FunBrain_so;
   var _loc2_ = _loc3_.userData;
   if(_loc2_.trainLoc == null)
   {
      _loc2_.trainLoc = trainLoc = "Subway";
   }
   else
   {
      trainLoc = _loc2_.trainLoc;
   }
   if(train != null && trainLoc != _root.desc)
   {
      train.doHide();
   }
}
function setTrainLoc(sceneName)
{
   trainLoc = uData.trainLoc = sceneName;
   char.avatar.FunBrain_so.flush();
}
function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(0);
}
function init()
{
   if(char.avatar.checkEvent("zombie_rodeTrain") == true)
   {
      topExit.desc = ["SubwayBunker",684,832];
   }
   else
   {
      topExit.desc = ["Subway",1836,372];
      leverBox.onPress = doClick;
      leverBox.targetFunction = atBox;
      leverBox.onRollOver = _root.useArrow;
   }
   topExit.labelText = "EXIT";
   topExit.angle = 360;
   delete topExit.targetFunction;
   delete topExit.onPress;
   topExit.onRelease = doExitClick;
   charSO = char.avatar.FunBrain_so;
   if(charSO.data.zombieTrainLights != true)
   {
      darkOverlay.lamp0._visible = darkOverlay.lamp1._visible = darkOverlay.lamp2._visible = false;
   }
   initBack();
}
function init2()
{
   lightsClick.onPress = doClick;
   lightsClick.onRollOver = _root.useArrow;
   lightsClick.targetFunction = doLights;
}
function doClick()
{
   char.clickClipTarget(this);
}
function doExitClick()
{
   char.clickClipTarget(this);
   this.onEnterFrame = waitHit;
}
function doLights()
{
   if(charSO.data.zombieTrainLights == true)
   {
      darkOverlay.lamp0._visible = darkOverlay.lamp1._visible = darkOverlay.lamp2._visible = false;
      charSO.data.zombieTrainLights = false;
   }
   else
   {
      darkOverlay.lamp0.pct = 0.2;
      darkOverlay.lamp0.timer = 0;
      darkOverlay.lamp0.onEnterFrame = flickerOn;
      charSO.data.zombieTrainLights = true;
   }
   charSO.flush();
}
function flickerOn()
{
   if(++this.timer > 31)
   {
      this._visible = darkOverlay.lamp1._visible = darkOverlay.lamp2._visible = true;
      delete this.onEnterFrame;
      return undefined;
   }
   if(this._visible)
   {
      if(Math.random() > this.pct)
      {
         this._visible = darkOverlay.lamp1._visible = darkOverlay.lamp2._visible = false;
      }
   }
   else if(Math.random() < this.pct)
   {
      this._visible = darkOverlay.lamp1._visible = darkOverlay.lamp2._visible = true;
   }
   this.pct += 0.04;
}
function waitHit()
{
   if(char.targetClip != this || char.trackingClip != true)
   {
      delete this.onEnterFrame;
      return undefined;
   }
   var _loc2_ = char._x - this._x;
   if(Math.abs(_loc2_) > this._width / 2)
   {
      return undefined;
   }
   _loc2_ = char._y - this._y;
   if(_loc2_ < 50)
   {
      char.exitRoom(this);
   }
}
function initBack()
{
   var _loc2_ = -4;
   var _loc3_ = new flash.display.BitmapData(rightLimit + 32,downLimit,false,0);
   _loc3_.draw(bdVector,new flash.geom.Matrix(1,0,0,1,- _loc2_,0));
   bdVector.swapDepths(this.getNextHighestDepth());
   bdVector.removeMovieClip();
   quickScroll = new QuickScroll(bd,_loc3_,rightLimit,_loc2_);
}
function atBox()
{
   animate(-1);
}
function animate(dir)
{
   _root.takeClick._visible = true;
   if(fader == null)
   {
      fader = this.createEmptyMovieClip("fader",this.getNextHighestDepth());
      fader._x = - _root.camera._x - 10;
      fader._y = - _root.camera._y - 10;
      fader.beginFill(0,100);
      fader.lineTo(rightLimit + 20,0);
      fader.lineTo(rightLimit + 20,downLimit + 20);
      fader.lineTo(0,downLimit + 20);
      fader.endFill();
      fader._alpha = 0;
   }
   else
   {
      fader._alpha = 0;
      fader._visible = true;
   }
   trainDir = dir;
   quickScroll.doStart(dir / 2);
   time = 0;
   this.onEnterFrame = fadeOut;
}
function fadeOut()
{
   if(++time >= 60)
   {
      quickScroll.doStart((- trainDir) / 2);
      this.onEnterFrame = fadeIn;
   }
}
function fadeIn()
{
   fader._alpha -= 2;
   if(--time <= 0)
   {
      animateDone();
   }
}
function animateDone()
{
   char.avatar.completeEvent("zombie_rodeTrain");
   quickScroll.doStop();
   _root.takeClick._visible = false;
   delete this.onEnterFrame;
   fader._visible = false;
   delete leverBox.onPress;
   delete leverBox.onRollOver;
   delete leverBox.targetFunction;
   topExit.desc = ["SubwayBunker",684,832];
   _root.manualSay(char,"That\'s the end of\nthe line.");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 396;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Subway Interior";
roomNo = 752;
var trainLoc;
notebookNum = 706;
pamphletNum = 707;
mapNum = 708;
flashlightNum = 709;
carKeysNum = 710;
subwayPassNum = 711;
energyBoostNum = 712;
boltCuttersNum = 713;
lightBulbNum = 714;
cameraNum = 715;
keycardNum = 716;
cellPhoneNum = 717;
coffeeNum = 718;
blueberriesNum = 719;
medicalGunNum = 720;
superAntidote = 721;
medallionNum = 1032;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
loadSharedContent();
_root.makeBackground();
var minAngle = -80;
var maxAngle = 0;
var curAngle;
var trainDir;
var fader;
var time;
var quickScroll;
var charSO;
