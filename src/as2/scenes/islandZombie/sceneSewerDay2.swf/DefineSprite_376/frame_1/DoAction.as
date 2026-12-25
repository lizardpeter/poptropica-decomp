function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(2);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16760231, 5323563, 3, 355, "z_survivalist", 1, "z_survivalist", "z_survivalist", "pvampire_girl02", 1, 1, "z_survivalist", 1);
   char1.avatar.nextFrame();
   char1.maxRight = rightLimit + 100;
   char1.maxLeft = -100;
   char1.startX = char1._x;
   char1.startY = char1._y;
   char2.createNPC(0, 0, 0, 0, "specific", 1, 1, 16760231, 5323563, 3, 355, "z_survivalist", "z_survivalist", "z_survivalist", "z_survivalist", "pvampire_girl02", 1, 1, "z_survivalist", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   sharedContent.makeZombie(char1);
   setSprayer();
   setUpCrate();
   setUpPumps();
   onEnterFrame = updateScene;
   if(!char.avatar.checkItem(721))
   {
      char.avatar.getItem(721);
   }
}
function setSprayer()
{
   sprayHit.id = null;
   bounceSpray.sprayArrow._visible = false;
   bounceMC.onRollOver = _root.useArrow;
   bounceMC.onRelease = clickBouncer;
}
function turnOffSprayLift()
{
   sprayHit.id = null;
   bounceSpray.onEnterFrame = null;
   bounceMC.onRelease = clickBouncer;
}
function clickBouncer()
{
   char.clickClipTarget(bounceTarget);
   bounceTarget.targetFunction = reachBouncer;
}
function reachBouncer()
{
   char.vSpeed = -10;
   bounceSpray.onEnterFrame = addDrop;
   sprayHit.id = "hit";
   bounceMC.wheel.gotoAndPlay("rotateWheel");
   delete bounceMC.onRelease;
   setTimeout(turnOffSprayLift, 1500);
}
function init2()
{
}
function bounceChar()
{
}
function setUpCrate()
{
   crateWall._alpha = cratePlatform._alpha = 0;
   crate.onEnterFrame = checkCrateHit;
}
function checkCrateHit()
{
   if(char.currentWallHit == crateWall)
   {
      pushX = char._x < crate._x ? 1 : -1;
      crate._x = crateWall._x = cratePlatform._x += pushX;
   }
}
function useAntidote()
{
}
function setUpPumps()
{
   for(i = 1; i <= 3; i++)
   {
      _root.convertToBitmap(this["pump" + i], false);
      wheel = this["wheel" + i];
      wheel.myTarget = this["wheelTarget" + i];
      wheel.onRollOver = _root.useArrow;
      wheel.onRelease = clickWheel;
      wheel.myTarget.myWheel = wheel;
      wheel.myTarget.myWater = this["water" + i];
      wheel.myTarget.mySpray = this["spray" + i];
      wheel.myTarget.mySpray.sprayArrow._visible = false;
      wheel.myTarget.sprayDriver = darkOverlay.attachMovie("SprayDriver", "sprayDriver" + darkOverlay.getNextHighestDepth(), darkOverlay.getNextHighestDepth());
      wheel.myTarget.sprayDriver._x = wheel.myTarget._x;
      wheel.myTarget.sprayDriver._y = wheel.myTarget._y;
      wheel.myTarget.sprayDriver._alpha = 0;
      wheel.myTarget.sprayDriver._visible = false;
      sharedContent.addZombieLight(wheel.myTarget.sprayDriver);
   }
   this.pump2._xscale *= -1;
}
function clickWheel()
{
   char.clickClipTarget(this.myTarget);
   this.myTarget.targetFunction = reachWheelTarget;
}
function reachWheelTarget()
{
   this.myWheel.gotoAndPlay("rotateWheel");
   this.mySpray.onEnterFrame = addDrop;
   _root.takeClick._visible = true;
   setTimeout(turnOffPump, 3000, this.myWheel);
   this.sprayDriver._visible = true;
}
function turnOffPump(wheelClip)
{
   wheelClip.myTarget.mySpray.onEnterFrame = null;
   _root.takeClick._visible = false;
   wheelClip.myTarget.sprayDriver._visible = false;
   char1._x = char1.targetX = char1.startX;
   char1._y = char1.ground = char1.startY;
   checkCompletedPumps();
}
function addDrop()
{
   drop = this.attachMovie("Drop", "drop" + this.getNextHighestDepth(), this.getNextHighestDepth());
   drop._x = Math.random() * 5;
   drop._y = Math.random() * 4 - 2;
   drop._xscale = drop._yscale = 50;
   drop._rotation = Math.random() * 360;
   drop.vx = 5 + Math.random() * 15;
   drop.vy = Math.random() * drop.vx / 4 - drop.vx / 8;
   drop.onEnterFrame = moveDrop;
}
function moveDrop()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 10;
   this._alpha += -5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function useAntidote()
{
   curAntidoteTarget = undefined;
   for(i = 1; i <= 3; i++)
   {
      curTarget = this["wheelTarget" + i];
      if(Math.abs(char._x - curTarget._x) < 200 && Math.abs(char._y - curTarget._y) < 50)
      {
         curAntidoteTarget = curTarget;
      }
   }
   if(curAntidoteTarget != undefined)
   {
      if(curAntidoteTarget.myWater._currentframe == 2)
      {
         _root.manualSay(char, "I've already added the antidote\nto this water supply pump.");
      }
      else
      {
         curAntidoteTarget.targetFunction = placeAntidote;
         char.clickClipTarget(curAntidoteTarget);
      }
   }
   else
   {
      _root.manualSay(char, "I need to find the main\nwater supply pumps.");
   }
}
function placeAntidote()
{
   completedPumps++;
   _root.pickedItem = 721;
   _root.giveTarget = char;
   _root.popup("givecard.swf");
   curWater = this.myWater;
   char.giveFunction = function()
   {
      delete this.giveFunction;
      curWater.gotoAndStop(2);
      showZombie();
   };
}
function showZombie()
{
   zombieDirection = 2 * (char._x > 1000) - 1;
   char1._x = char._x - zombieDirection * 450;
   char1._y = char1.ground = char._y;
   char1.targetX = char._x;
   _root.takeClick._visible = true;
   switch(completedPumps)
   {
      case 1:
         _root.manualSay(char, "1 down. 2 to go...");
         break;
      case 2:
         _root.manualSay(char, "2 down. 1 to go...");
         break;
      case 3:
         _root.manualSay(char, "That's all of them...");
         break;
      default:
         _root.manualSay(char, "That's better...");
   }
   char.sayFunction = function()
   {
      char._xscale = zombieDirection * char.charScale;
      _root.manualSay(char, "Yikes!");
      char.action("grief");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
      };
   };
}
function showNPC()
{
   zombieDirection = 2 * (char._x > 1000) - 1;
   char2._x = char._x - zombieDirection * 400;
   char2._y = char2.ground = char._y;
   char2.targetX = char._x - zombieDirection * 300;
   _root.takeClick._visible = true;
   char2.onPress();
   char2.interaction = "phrase";
   char2.talkyText = "I owe you one, partner.\nYou just let me know when\nyou need a wingman.";
   char2.sayFunction = function()
   {
      char.avatar.completeEvent("zombie_bonusCompleted");
      _root.popup("Zombie/bonusQuestFinish.swf", true);
      _root.closePopupFunction = function()
      {
         char.exitRoom(exitClick);
      };
   };
}
function checkCompletedPumps()
{
   if(completedPumps >= 3)
   {
      showNPC();
   }
}
function updateScene()
{
   if(sharedContent.zombieTouchTimer.wait < 20)
   {
      delete onEnterFrame;
      loseText = "You've been infected! Find a way to stop and cure that zombie before he reaches you!";
      _root.popup("Zombie/loseScreen.swf", false);
   }
}
function doRetry()
{
   char.loadScene(_root.desc, 295, 365);
}
function doQuit()
{
   char.exitRoom(exitClick);
}
baseGround = 2700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Zombie Bonus Quest";
roomNo = 0;
completedPumps = 0;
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
_root.makeForeground();
