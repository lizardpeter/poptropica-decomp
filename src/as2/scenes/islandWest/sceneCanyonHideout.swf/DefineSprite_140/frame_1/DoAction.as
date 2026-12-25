function loadHorses(char_cnt)
{
   if(train._visible && char.avatar.checkEvent("west_fixedClock"))
   {
      train.loadMovie("scenes/islandWest/assets/train.swf");
   }
   else
   {
      train._visible = false;
   }
   var numHorses = char_cnt;
   var Horses = new Array();
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = undefined;
   for(var _loc2_ = 1; _loc2_ <= numHorses; _loc2_++)
   {
      _loc3_ = this["horse" + _loc2_];
      Horses.push(_loc3_);
      _loc4_.loadClip("scenes/islandWest/assets/horse.swf", _loc3_);
   }
   this.createEmptyMovieClip("horseLoadCheck", getNextHighestDepth());
   horseLoadCheck.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < Horses.length; _loc2_++)
      {
         if(Horses[_loc2_].loadingFinished)
         {
            Horses[_loc2_].createNPC(0, 0, 0, 0);
            Horses[_loc2_].avatar.nextFrame();
            Horses[_loc2_].char._visible = false;
            Horses[_loc2_].nextFrame();
            Horses[_loc2_] = null;
            numHorses--;
         }
      }
      if(numHorses == 0 && (train.loadingFinished || !train._visible))
      {
         delete this.onEnterFrame;
         loadHorse();
      }
   };
}
function loadHorse()
{
   char.isChar = true;
   delete char.onPress;
   delete char.onRollOver;
   this.cookie = char.avatar.FunBrain_so.data;
   if(!cookie.userData)
   {
      cookie.userData = new Object();
   }
   if(!cookie.userData.horseData)
   {
      cookie.userData.horseData = new Object();
      cookie.userData.horseData.inHorse = false;
      cookie.userData.horseData.horseScene = "WestMain";
      cookie.userData.horseData.horseX = 4820;
      cookie.userData.horseData.horseY = 1238;
   }
   if(cookie.userData.horseData.inHorse)
   {
      horse._x = cookie[_root.desc + "xPos"];
      horse._y = cookie[_root.desc + "yPos"];
   }
   else if(cookie.userData.horseData.horseScene == _root.desc)
   {
      horse._x = cookie.userData.horseData.horseX;
      horse._y = cookie.userData.horseData.horseY;
   }
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("scenes/islandWest/assets/horse.swf", horse);
   horseLoadCheck.onEnterFrame = function()
   {
      if(horse.loadingFinished)
      {
         delete this.onEnterFrame;
         initHorse();
      }
   };
}
function initHorse()
{
   initHorses();
   horse.createBackPlayer();
   horse.avatar.nextFrame();
   horse.char._visible = false;
   delete horse.onRollOver;
   delete horse.onPress;
   if(cookie.userData.horseData.inHorse)
   {
      savedInit = init;
      init = function()
      {
         savedInit();
         horse._xscale = horse.charScale * cookie.dir;
         horse.avatar.enterHorse();
      };
   }
   else if(cookie.userData.horseData.horseScene != _root.desc)
   {
      horse._visible = false;
      horsePlatform.id = null;
   }
   _root.nextFrame();
}
function callHorse()
{
   _root.takeClick._visible = true;
   char.avatar.loadPart("item", "wwWhistle");
   char.action("sing");
   horseLoadCheck.onEnterFrame = function()
   {
      if(char.charState != "action")
      {
         delete this.onEnterFrame;
         char.avatar.loadPart("item", char.avatar.itemFrame);
         _root.takeClick._visible = false;
         horse._visible = true;
         horsePlatform.id = "hit";
         horse.clickClipTarget(player);
         player.clickClipTarget(horse);
         cookie.userData.horseData.horseScene = _root.desc;
         cookie.userData.horseData.horseX = Math.round(horse._x);
         cookie.userData.horseData.horseY = Math.round(horse._y);
      }
   };
}
function redefineSendSceneVisit()
{
   savedSendSceneVisit = _root.sendSceneVisit;
   _root.sendSceneVisit = function()
   {
      if(horse._visible)
      {
         cookie.userData.horseData.horseScene = _root.desc;
         cookie.userData.horseData.horseX = Math.round(horse._x);
         cookie.userData.horseData.horseY = Math.round(horse._y);
         char.avatar.setUserField("horseData", cookie.userData.horseData);
      }
      savedSendSceneVisit();
   };
}
function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed", 10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris", 11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function init()
{
   if(char.avatar.checkEvent("west_beatMustachio"))
   {
      wonGame = true;
      hideEveryone();
   }
   else if(finalChase)
   {
      hideEveryone();
      horse1._visible = true;
      char._x = 2088;
      char._y = 1372;
      horse1._x = horse1.targetX = 2100;
      char.avatar.FunBrain_so.data.WestMap_finale = true;
   }
   else
   {
      setDoorExit();
      setBandits();
   }
   char.avatar.FunBrain_so.data.WestMap_location = "Hideout";
}
function init2()
{
   if(!wonGame && finalChase)
   {
      _root.takeClick._visible = true;
      panChar = horse1;
      horse1.targetX = -700;
      horse1.canRun = true;
      horse1.maxSpeed = 20;
      onEnterFrame = function()
      {
         if(horse1._x < -600)
         {
            delete onEnterFrame;
            horse1._visible = false;
            panChar = char;
            _root.takeClick._visible = false;
            char._xscale = char.charScale;
            _root.manualSay(char, "Mustachio is heading\ninto the desert! I've\ngot to catch him!");
         }
      };
   }
}
function hideEveryone()
{
   horse1._visible = false;
   char1._visible = false;
   char2._visible = false;
   char3._visible = false;
   doorExit._visible = false;
}
function setDoorExit()
{
   doorExit.targetFunction = function()
   {
      _root.popup("West/finalShootout.swf", true, true, true);
   };
}
function winShootout()
{
   _root.popupClip.onRollOver = _root.popupClose.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   char.avatar.completeEvent("west_wonFinalShootout");
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 20)
      {
         delete onEnterFrame;
         char.exitRoom(doorExit);
      }
   };
}
function loseShootout()
{
   _root.popupClose.btnClose.onRelease();
}
function startInvisibilityPotion()
{
   isInvisible = true;
}
function setBandits()
{
   char2.avatar.gotoAndPlay("read");
   char3.avatar.gotoAndPlay("read");
   savedPanMax = _root.panMax;
   onEnterFrame = function()
   {
      if((!isInvisible || char.avatar.inHorse) && char._x > banditsTarget._x + 10)
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(banditsTarget);
         char.mouseFollow = false;
      }
   };
   banditsTarget.targetFunction = function()
   {
      _root.panMax = 30;
      panChar = banditsPan;
      _root.manualSay(char2, "You boys hear something?");
      char2.sayFunction = function()
      {
         _root.manualSay(char1, "Prob'ly just some\ndirty desert varmint.");
         char1.sayFunction = function()
         {
            panChar = char;
            _root.panMax = savedPanMax;
            _root.manualSay(char, "If I go any farther\nthey'll see me!");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
            };
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16703704, 15162414, "squint", "prisoner4", "MaintenanceMan", 1, "wwPrisoner", "wwCattledriver", "wwPonyExpress", 1, "wwPeaShooter", "wwPrisoner", 1);
   char1.avatar.nextFrame();
   char1.avatar.meanEyes();
   char1.interaction = "none";
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 0, "squint", "wwBanditGirl", "snootyLady", "wwBanditGirl", 1, "wwBanditGirl", "wwBanditGirl", 1, "wwSpudGun", "wwBanditGirl", "wwBanditGirl");
   char2.avatar.nextFrame();
   char2.avatar.meanEyes();
   char2.interaction = "none";
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4470824, "squint", "shark", "goatScar", 1, "wwMexBandiit", "wwPonyExpress", "wwPonyExpress", 1, "wwPeaShooter", "wwMexBandit", "wwDeputy");
   char3.avatar.nextFrame();
   char3.avatar.meanEyes();
   char3.interaction = "none";
   loadHorses(1);
}
function initHorses()
{
   look = "1,16432566,9837596,13146001,52,squint,shadowScar,wwMustachioB,4,wwMustachioB,wwMustachioB,captCrawfish,1,1,wwMustachioB,wwMustachioB,wwMustachioB,none:";
   if(char.avatar.checkEvent("west_wonFinalShootout"))
   {
      finalChase = true;
      horse1.setHorseLook(0, 0, 3, look);
   }
   else
   {
      horse1.setHorseLook(100, 100, 3);
   }
   horse1.isMasked = false;
}
baseGround = 1463;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Canyon Hideout";
roomNo = 404;
var char = player;
redefineSendSceneVisit();
letterNum = 260;
oilNum = 261;
panNum = 262;
keyNum = 263;
badgeNum = 264;
portraitNum = 265;
peaGunNum = 266;
spudGunNum = 267;
goldMapNum = 268;
lassoNum = 269;
saddleNum = 270;
nuggetNum = 271;
tonicsNum = 272;
hideoutMapNum = 273;
tulipNum = 274;
costumeNum = 275;
whistleNum = 276;
medallionNum = 1017;
loadTumbleweed();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(3);
