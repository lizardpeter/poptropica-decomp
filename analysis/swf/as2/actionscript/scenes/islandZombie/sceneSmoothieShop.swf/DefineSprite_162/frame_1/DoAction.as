function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   aColors = [16737808,3390208,10027263];
   var _loc3_ = 1;
   while(_loc3_ <= 3)
   {
      sprayMC = this["spray" + _loc3_];
      sprayMC.bSpraying = false;
      sprayMC.sprayArrow._visible = false;
      sprayMC.sprayColor = aColors[_loc3_ - 1];
      btnMC = this["sprayHitMC" + _loc3_];
      btnMC.sprayMC = sprayMC;
      btnMC.onRollOver = _root.useArrow;
      btnMC.onPress = toggleSoda;
      _loc3_ = _loc3_ + 1;
   }
   if(!char.avatar.checkItem(pamphletNum))
   {
      setPamphlet();
   }
   if(!char.avatar.checkItem(energyBoostNum) && !char.avatar.checkEvent("zombie_usedBlaster"))
   {
      setBlaster();
   }
   setExitClick();
}
function init2()
{
}
function toggleSoda()
{
   trace("toggleSoda! this.sprayMC.bSpraying = " + this.sprayMC.bSpraying);
   if(this.sprayMC.bSpraying)
   {
      this.sprayMC.onEnterFrame = null;
   }
   else
   {
      this.sprayMC.onEnterFrame = addDrop;
   }
   this.sprayMC.bSpraying = !this.sprayMC.bSpraying;
}
function addDrop()
{
   drop = this.attachMovie("Drop","drop" + this.getNextHighestDepth(),this.getNextHighestDepth());
   var _loc3_ = new flash.geom.Transform(drop);
   var _loc2_ = new flash.geom.ColorTransform();
   _loc2_.rgb = this.sprayColor;
   _loc3_.colorTransform = _loc2_;
   drop._x = Math.random() * 5;
   drop._y = Math.random() * 4 - 2;
   drop._xscale = drop._yscale = 25;
   drop.speed = 3 + Math.random() * 2;
   drop.onEnterFrame = moveDrop;
}
function moveDrop()
{
   this._x += this.speed;
   if(this._x > 24)
   {
      this.removeMovieClip();
   }
}
function setPamphlet()
{
   pamphletHit.onRollOver = _root.useArrow;
   pamphletHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   pamphletHit.targetFunction = function()
   {
      this._visible = false;
      char.avatar.getItem(pamphletNum);
      _root.pickedItem = pamphletNum;
      _root.popup("getcard.swf");
   };
}
function setBlaster()
{
   blastersHit.onRollOver = _root.useArrow;
   blastersHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   blastersHit.targetFunction = function()
   {
      this._visible = false;
      char.avatar.getItem(energyBoostNum);
      _root.pickedItem = energyBoostNum;
      _root.popup("getcard.swf");
   };
}
function setExitClick()
{
   exitClick.desc = ["Financial",1630,2420];
   exitClick.labelText = "EXIT";
   exitClick.angle = 360;
}
baseGround = 538;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Smoothie Shop";
roomNo = 748;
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
