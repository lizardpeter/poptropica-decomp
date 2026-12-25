function setOverlay()
{
   createEmptyMovieClip("overlay",getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf",overlay);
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
      this._x = - _root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = - _root.camera._y;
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
         radians = Math.atan2(dy,dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function generateScene()
{
   i = 1;
   while(i <= 10)
   {
      asset = "BackClip" + Math.ceil(Math.random() * numBackClips);
      clip = bgVector.backClips.attachMovie(asset,"clip" + bgVector.backClips.getNextHighestDepth(),bgVector.backClips.getNextHighestDepth());
      clip._x = Math.random() * rightLimit;
      clip._y = 620;
      clip._xscale = clip._yscale += (- Math.random()) * 20;
      if(Math.random() < 0.5)
      {
         clip._xscale *= -1;
      }
      i++;
   }
   i = 1;
   while(i <= 10)
   {
      asset = "MidClip" + Math.ceil(Math.random() * numMidClips);
      clip = bgVector.attachMovie(asset,"clip" + bgVector.getNextHighestDepth(),bgVector.getNextHighestDepth());
      clip._x = Math.random() * rightLimit;
      clip._y = 620 + i * 1;
      clip._xscale = clip._yscale += (- Math.random()) * 20;
      if(Math.random() < 0.5)
      {
         clip._xscale *= -1;
      }
      i++;
   }
   i = 1;
   while(i <= 10)
   {
      asset = "GroundClip" + Math.ceil(Math.random() * numGroundClips);
      clip = bgVector.attachMovie(asset,"clip" + bgVector.getNextHighestDepth(),bgVector.getNextHighestDepth());
      clip._x = Math.random() * rightLimit;
      clip._y = 714 + i * 1;
      clip._xscale = clip._yscale += (- Math.random()) * 20;
      if(Math.random() < 0.5)
      {
         clip._xscale *= -1;
      }
      i++;
   }
   if(char.avatar.FunBrain_so.data.motorcycleInRiver)
   {
      char.avatar.FunBrain_so.data.motorcycleInRiver = false;
      i = 1;
      while(i <= 10)
      {
         asset = "RiverClip" + Math.ceil(Math.random() * numRiverClips);
         clip = bgVector.attachMovie(asset,"clip" + bgVector.getNextHighestDepth(),bgVector.getNextHighestDepth());
         clip._x = Math.random() * rightLimit;
         clip._y = 788 + i * 1;
         clip._xscale = clip._yscale += (- Math.random()) * 20;
         if(Math.random() < 0.5)
         {
            clip._xscale *= -1;
         }
         i++;
      }
   }
   else
   {
      bgVector.river._visible = false;
   }
   bgVector.bike.swapDepths(bgVector.getNextHighestDepth());
   _root.makeBackdrop();
   _root.makeBackground();
}
function init()
{
   generateScene();
   setOverlay();
}
function init2()
{
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 120)
      {
         delete onEnterFrame;
         if(!char.avatar.checkEvent("cryptid_usedMatches"))
         {
            _root.manualSay(char,"It\'s too dark to see\nor do anything here!");
         }
         else if(!char.avatar.checkItem(directionsNum))
         {
            _root.manualSay(char,"I\'ll never be able to find my\nway around in these woods without\nsome sort of directions.");
         }
         else
         {
            _root.manualSay(char,"Hmm, I don\'t see anything here.\nI should take another look\nat that message.");
         }
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 730;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Random Forest";
roomNo = 366;
hasItems = false;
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
numBackClips = 4;
numMidClips = 8;
numGroundClips = 2;
numRiverClips = 3;
_root.loadSceneChars(0);
