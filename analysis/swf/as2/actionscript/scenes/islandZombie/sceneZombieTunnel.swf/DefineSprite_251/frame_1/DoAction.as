function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(numChars);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.walkRadius = 140;
   char2.walkRadius = 130;
   char3.walkRadius = 110;
   char4.walkRadius = 130;
   char5.walkRadius = 320;
   char6.walkRadius = 50;
   i = 1;
   while(i <= numChars)
   {
      charZombie = this["char" + i];
      charZombie.startX = charZombie._x;
      charZombie.startY = charZombie._y;
      charZombie.createNPC(charZombie.walkRadius,charZombie.walkRadius,0,0,"random",undefined,"normal");
      charZombie.avatar.nextFrame();
      i++;
   }
   _root.nextFrame();
}
function init()
{
   i = 1;
   while(i <= numChars)
   {
      charZombie = this["char" + i];
      sharedContent.makeZombie(charZombie);
      i++;
   }
   sharedContent.addZombieLight(darkOverlay.headlight);
   darkOverlay.headlight._visible = false;
   leftExit._visible = false;
   onEnterFrame = checkCharPosition;
   setAlarmLight();
   setBeanClick();
   setMiscClicks();
   setHordeHit();
   if(!char.avatar.checkEvent("zombie_sawFirstZombie"))
   {
      setFirstSighting();
   }
   if(char.avatar.checkEvent("zombie_scaredTunnelHorde"))
   {
      scaredTunnelHorde = true;
      darkOverlay.headlight._visible = true;
      positionRaisedTruckBed();
      leftExit._visible = true;
      delete hordeChecker.onEnterFrame;
      char6._x = -200;
      char6.Static = true;
   }
   if(char.avatar.checkItem(carKeysNum))
   {
      keys._visible = false;
   }
   else
   {
      setKeys();
   }
}
function init2()
{
}
function checkCharPosition()
{
   if(char._x < switchX && !charIsLeft || char._x > switchX && charIsLeft)
   {
      switchZombiePositions();
   }
}
function setFirstSighting()
{
   char._x = 6683;
   char._y = 325;
   savedPanMax = _root.panMax;
   sightingTarget.onEnterFrame = function()
   {
      if(char._x < this._x)
      {
         _root.takeClick._visible = true;
         _root.panMax = 20;
         panChar = char1;
         char.mouseFollow = false;
         char.clickClipTarget(this);
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 120)
            {
               _root.panMax = savedPanMax;
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               char.avatar.completeEvent("zombie_sawFirstZombie");
               sightingTarget.onEnterFrame = checkFirstLightOnZombie;
            }
            else if(this.wait == 90)
            {
               panChar = char;
            }
         };
      }
   };
   sightingTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      char.action("tremble");
   };
}
function checkFirstLightOnZombie()
{
   if(darkOverlay.beam._visible && (char1.zombieUpdater.isAnnoyed || char2.zombieUpdater.isAnnoyed || char3.zombieUpdater.isAnnoyed || char4.zombieUpdater.isAnnoyed || char5.zombieUpdater.isAnnoyed || char6.zombieUpdater.isAnnoyed))
   {
      delete this.onEnterFrame;
      _root.manualSay(char,"Light seems to bother them,\nbut the flashlight isn\'t strong\nenough to drive them away.");
   }
}
function switchZombiePositions()
{
   charIsLeft = !charIsLeft;
   i = 1;
   while(i <= 4)
   {
      curChar = this["char" + i];
      if(charIsLeft && !scaredTunnelHorde)
      {
         curChar._x = curChar.targetX = 50 * i;
         curChar.maxRight = curChar._x + 100;
         curChar.maxLeft = curChar._x - 100;
         curChar._y = curChar.targetY = curChar.ground = curChar.maxUp = curChar.maxDown = baseGround;
      }
      else
      {
         curChar._x = curChar.targetX = curChar.startX;
         curChar.maxRight = curChar._x + curChar.walkRadius;
         curChar.maxLeft = curChar._x - curChar.walkRadius;
         curChar._y = curChar.targetY = curChar.ground = curChar.maxUp = curChar.maxDown = curChar.startY;
      }
      i++;
   }
}
function setAlarmLight()
{
   darkOverlay.alarmLight.t = 0;
   darkOverlay.alarmLight.onEnterFrame = function()
   {
      this.t += 0.2;
      this._visible = Math.sin(this.t) > 0;
   };
}
function setBeanClick()
{
   beanClick.onRollOver = _root.useArrow;
   beanClick.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   beanClick.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char,"The car door is locked.");
   };
   truckBedLever.onRollOver = _root.useArrow;
   truckBedLever.onRelease = function()
   {
      char.clickClipTarget(leverTarget);
   };
   leverTarget.targetFunction = function()
   {
      delete truckBedLever.onRollOver;
      delete truckBedLever.onRelease;
      char._xscale = - char.charScale;
      char.action("place");
      _root.takeClick._visible = true;
      placeFunction = function()
      {
         delete placeFunction;
         raiseTruckBed();
      };
   };
}
function useCarKeys()
{
   if(Math.abs(char._x - beanClick._x) < 300)
   {
      char.clickClipTarget(beanClick);
      beanClick.targetFunction = function()
      {
         char._xscale = char.charScale;
         _root.takeClick._visible = true;
         _root.manualSay(char,"The key fits!");
         char.sayFunction = function()
         {
            delete char.sayFunction;
            _root.takeClick._visible = false;
            _root.popup("Zombie/dashboard.swf",true,true);
         };
      };
   }
   else
   {
      _root.manualSay(char,"It looks like these\nare the keys to\na Dorf Bean car.");
   }
}
function turnLightsOn()
{
   if(!darkOverlay.headlight._visible)
   {
      darkOverlay.headlight._visible = true;
      panToExit();
   }
}
function turnLightsOff()
{
   if(darkOverlay.headlight._visible)
   {
      darkOverlay.headlight._visible = false;
   }
}
function panToExit()
{
   _root.panMax = 20;
   _root.takeClick._visible = true;
   panChar = leftExit;
   leftExit.wait = 0;
   leftExit.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 90)
      {
         delete this.onEnterFrame;
         _root.panMax = savedPanMax;
         panChar = char;
         _root.takeClick._visible = false;
      }
   };
   if(truckRaised && darkOverlay.headlight._visible)
   {
      char.avatar.completeEvent("zombie_scaredTunnelHorde");
      leftExit._visible = true;
      delete hordeChecker.onEnterFrame;
   }
}
function raiseTruckBed()
{
   truckRaised = true;
   if(darkOverlay.headlight._visible)
   {
      panToExit();
   }
   _root.takeClick._visible = true;
   truckBed.onEnterFrame = function()
   {
      this._rotation += -0.1;
      truckBedPlatform._rotation += -0.1;
      darkOverlay.headlight._rotation += -0.15;
      truckBedLever._rotation += -1;
      if(this._rotation <= -17)
      {
         delete this.onEnterFrame;
         positionRaisedTruckBed();
         _root.takeClick._visible = false;
      }
   };
}
function positionRaisedTruckBed()
{
   truckBed._rotation = -17;
   truckBedPlatform._rotation = -17;
   darkOverlay.headlight._rotation = -25.5;
   beanClick._x -= 30;
   beanClick._y -= 75;
   delete truckBedLever.onRollOver;
   delete truckBedLever.onRelease;
}
function setMiscClicks()
{
   dashClick.onRollOver = _root.useArrow;
   dashClick.onRelease = function()
   {
      _root.manualSay(char,"Looks like someone left\ntheir dash lights on.");
   };
   bananaClick.onRollOver = _root.useArrow;
   bananaClick.onRelease = function()
   {
      _root.manualSay(char,"Yuck, what a mess!\nPeople must have been in a\nhurry to get out of here.");
   };
}
function setKeys()
{
   keys.item = carKeysNum;
   keys.id = "hit";
   keys.funcName = "itemHit";
   keys.onRollOver = _root.useArrow;
   keys.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   keys.shine.t = 0;
   keys.shine.onEnterFrame = function()
   {
      this.t += 0.1;
      this._alpha = 200 * Math.sin(this.t) - 100;
      this._rotation += 5;
   };
}
function setHordeHit()
{
   createEmptyMovieClip("hordeChecker",getNextHighestDepth());
   hordeChecker.wait = 0;
   hordeChecker.onEnterFrame = function()
   {
      if(darkOverlay.beam._visible && _xmouse < 1000 && (char1.zombieUpdater.isAnnoyed || char2.zombieUpdater.isAnnoyed || char3.zombieUpdater.isAnnoyed || char4.zombieUpdater.isAnnoyed || char6.zombieUpdater.isAnnoyed))
      {
         if(this.wait <= 0)
         {
            _root.manualSay(char,"Blerg! This flashlight\nisn\'t strong enough\nto drive them away.");
         }
         this.wait = 30;
      }
      this.wait--;
   };
}
baseGround = 638;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fort Savini Tunnel";
roomNo = 739;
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
switchX = 1830;
charIsLeft = false;
forceFleeDirection = 1;
savedPanMax = _root.panMax;
_root.makeBackground();
numChars = 6;
