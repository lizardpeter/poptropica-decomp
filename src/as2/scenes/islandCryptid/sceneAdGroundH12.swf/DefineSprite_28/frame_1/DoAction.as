function setOverlay()
{
   createEmptyMovieClip("overlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf", overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy, dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite", 1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function init()
{
   setKiteHolder();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = 0;
rightLimit = 776;
upLimit = 0;
downLimit = 480;
ad = true;
roomName = "Ad Ground Horizontal";
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
_root.makeBackground();
_root.loadSceneChars(0);
