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
   i = 1;
   while(i <= numChars)
   {
      charZombie = this["char" + i];
      charZombie.createNPC(200,200,0,0,"random",undefined,both);
      charZombie.avatar.nextFrame();
      i++;
   }
   char3.maxRight = char3._x + 20;
   char3.maxLeft = char3._x - 20;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkItem(medallionNum))
   {
      setWon();
      i = 3;
      while(i <= 4)
      {
         charZombie = this["char" + i];
         sharedContent.makeZombie(charZombie);
         i++;
      }
   }
   else
   {
      i = 1;
      while(i <= numChars)
      {
         charZombie = this["char" + i];
         sharedContent.makeZombie(charZombie);
         i++;
      }
   }
   setLanternLine();
   setSewerExit();
   if(char.avatar.checkEvent("zombie_usedLightBulb"))
   {
      turnOnLanterns();
   }
   else
   {
      turnOffLanterns();
   }
   if(char.avatar.checkEvent("zombie_usedBoltCutters"))
   {
      openWharfExit();
   }
   else
   {
      setLock();
   }
}
function init2()
{
}
function setWon()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thank goodness the\nzombie outbreak is over!";
   char2.interaction = "phrase";
   char2.talkyText = "Just to be safe, I\'m only\neating candy from now on.";
   char5.interaction = "phrase";
   char5.talkyText = "It\'s going to take awhile\nto fix all this mess.";
}
function setLanternLine()
{
   lanternPlatform.targetY = lanternPlatform._y;
   lanternPlatform.startY = lanternPlatform._y;
   lanternPlatform.maxStretch = 250;
   lanternPlatform.maxY = lanternPlatform._y + lanternPlatform.maxStretch;
   lanternPlatform.ay = 0;
   lanternPlatform.vy = 0;
   lanternPlatform.maxAY = 1;
   lanternPlatform.onEnterFrame = updateLanternPlatform;
   lanternLine = bg.createEmptyMovieClip("lanternLine",bg.getNextHighestDepth());
   lanternLine.px = lanternPlatform._x;
   lanternLine.py = lanternPlatform._y;
   lanternLine.lineColor = 2635058;
   lanternLine.leftX = lanternPlatform._x - lanternPlatform._width / 2;
   lanternLine.leftY = lanternPlatform._y;
   lanternLine.rightX = lanternPlatform._x + lanternPlatform._width / 2;
   lanternLine.rightY = lanternPlatform._y;
   lanternLine.onEnterFrame = updateLanternLine;
   lanterns = new Array();
   i = 1;
   while(i <= 4)
   {
      lantern = this["lantern" + i];
      lanterns.push(lantern);
      lantern.light = darkOverlay["lanternLight" + i];
      lantern.startX = lantern._x;
      sharedContent.addZombieLight(lantern.light);
      i++;
   }
}
function updateLanternPlatform()
{
   if(char.currentHit == this)
   {
      this.targetY = this.maxY;
      this.damp = 0.85;
      this.maxAY = 0.8;
      if(this.vy < 0 && this._y < this.startY)
      {
         this.vy = 0;
      }
   }
   else
   {
      this.targetY = this.startY;
      this.damp = 0.9;
      this.maxAY = 3;
   }
   this.ay = this.targetY - this._y;
   if(this.ay > this.maxAY)
   {
      this.ay = this.maxAY;
   }
   else if(this.ay < - this.maxAY)
   {
      this.ay = - this.maxAY;
   }
   this.vy += this.ay;
   this.vy *= this.damp;
   this._y += this.vy;
}
function updateLanternLine()
{
   if(char.currentHit == lanternPlatform)
   {
      this.px += (char._x - this.px) / 4;
   }
   else
   {
      this.px += (lanternPlatform._x - this.px) / 12;
   }
   this.py = lanternPlatform._y;
   this.clear();
   this.lineStyle(4,lineColor);
   this.moveTo(this.leftX,this.leftY);
   this.lineTo(this.px,this.py);
   this.lineTo(this.rightX,this.rightY);
   i = 0;
   while(i < lanterns.length)
   {
      curLantern = lanterns[i];
      curLantern._x += (curLantern.startX + (this.px - curLantern._x) * (this.py - lanternPlatform.startY) / 300 - curLantern._x) / 8;
      if(curLantern._x < this.px)
      {
         curLantern.sideX = lanternLine.leftX;
      }
      else
      {
         curLantern.sideX = lanternLine.rightX;
      }
      curLantern.ratio = (curLantern._x - curLantern.sideX) / (this.px - curLantern.sideX);
      curLantern._y = lanternPlatform.startY + curLantern.ratio * (this.py - lanternPlatform.startY);
      curLantern.light._x = curLantern._x;
      curLantern.light._y = curLantern._y + 50;
      i++;
   }
}
function setSewerExit()
{
   sewerExit.onRelease = function()
   {
      if(Math.abs(char3._x - this._x) > 100)
      {
         char.clickClipTarget(this);
      }
      else
      {
         _root.manualSay(char,"I\'ll need to find a\nway to drive those\nzombies away first.");
      }
   };
}
function turnOffLanterns()
{
   i = 1;
   while(i <= 4)
   {
      curLantern = this["lantern" + i];
      curLantern.gotoAndStop(1);
      darkOverlay["lanternLight" + i]._visible = false;
      curLantern.onRollOver = _root.useArrow;
      curLantern.onRelease = clickLantern;
      curLantern.targetFunction = reachLantern;
      i++;
   }
}
function turnOnLanterns()
{
   i = 1;
   while(i <= 4)
   {
      curLantern = this["lantern" + i];
      curLantern.gotoAndStop(2);
      darkOverlay["lanternLight" + i]._visible = true;
      delete curLantern.onRollOver;
      delete curLantern.onRelease;
      i++;
   }
}
function clickLantern()
{
   char.clickClipTarget(this);
}
function reachLantern()
{
   _root.manualSay(char,"One bulb is missing,\nand the whole string’s\nblown out!");
}
function useLightBulb()
{
   if(char.currentHit == lanternPlatform)
   {
      lantern3.targetFunction = function()
      {
         _root.takeClick._visible = true;
         char.action("place");
         placeFunction = function()
         {
            delete placeFunction;
            _root.pickedItem = lightBulbNum;
            _root.giveTarget = char;
            _root.popup("givecard.swf");
            char.giveFunction = function()
            {
               char.avatar.deleteItem(lightBulbNum);
               char.avatar.completeEvent("zombie_usedLightBulb");
               turnOnLanterns();
               _root.takeClick._visible = false;
            };
         };
      };
      char.clickClipTarget(lantern3);
   }
   else
   {
      _root.manualSay(char,"I can\'t use the light\nbulb right here.");
   }
}
function setLock()
{
   wharfExit._visible = false;
   lock.onRollOver = _root.useArrow;
   lock.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   lock.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char,"That\'s a big padlock, and\nI don\'t have a key.");
   };
}
function openWharfExit()
{
   lock.play();
   delete lock.onRollOver;
   delete lock.onRelease;
   wharfExit._visible = true;
}
function useBoltCutters()
{
   if(char.avatar.checkEvent("zombie_usedBoltCutters"))
   {
      _root.manualSay(char,"I already used the bolt\ncutters to open the gate.");
   }
   else if(Math.abs(char._x - lock._x) < 300)
   {
      lock.targetFunction = function()
      {
         char._xscale = char.charScale;
         char.action("pointitem");
         char.speed = 0;
         char._x = lock._x;
         openWharfExit();
         char.avatar.completeEvent("zombie_usedBoltCutters");
      };
      char.clickClipTarget(lock);
   }
   else
   {
      _root.manualSay(char,"There\'s no point in using\nthe bolt cutters right here.");
   }
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Chinatown";
roomNo = 742;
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
_root.makeBackdrop();
_root.makeBackground();
numChars = 5;
