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
   if(char.avatar.checkItem(medallionNum))
   {
      setWonIsland();
   }
   else
   {
      setStart();
   }
   char.avatar.FunBrain_so.data.WestMap_location = "DiamondPlains2";
}
function setStart()
{
   Townie2.interaction = "chat";
   Townie2.q3 = "Looks like you could use\na shave and a haircut.";
   Townie2.a3 = "I was swindled by a man in\nRock Ridge! He promised me\nthick, lustrous locks but I\ngot stuck with this!";
   if(char.avatar.checkEvent("west_fixedClock"))
   {
      Townie1.talkyText = "The train is here.";
      Townie3.talkyText = "3 o’clock, all aboard!";
      onEnterFrame = function()
      {
         if(char._x > Townie3._x - 50)
         {
            delete onEnterFrame;
            _root.manualSay(Townie3, "3 o’clock, all aboard!");
         }
      };
   }
   else
   {
      Townie1.talkyText = "I'm waiting for the train.";
      Townie3.interaction = "chat";
      Townie3.q3 = "Train coming soon?";
      Townie3.a3 = "Train comes at 3 o'clock sharp.\nOnly one problem -- the clock\ntower's not completed, so it's\nbeen a quarter to three for months!";
   }
}
function setWonIsland()
{
   Townie1.talkyText = "You caught him!";
   Townie2.talkyText = "The town is saved!";
   Townie3.talkyText = "Great Job!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   Townie1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 13806194, 7489066, "open", "wwSaloonGirl", "wwSaloonGirl", 1, "wwSaloonGirl", "wwSaloonGirl", "wwSaloonGirl", 1, 1, "wwSaloonGirl", 1);
   Townie2.createNPC(50, 50, 0, 0, "specific", 0, "norm", 16703704, 16362007, "open", "astroPrincess", "townie9", "franklin", "girlHair2", "wwBeardLady", "wwBeardLady", 1, 1, 1, 1);
   Townie3.createNPC(50, 0, 0, 0, "specific", 1, "undefined", 16441545, 10066329, "squint", "fisherman", "mustache1", "wwConductor", 1, "wwConductor", "wwConductor", 1, 1, 1, 1);
   for(i = 1; i <= 3; i++)
   {
      curChar = this["Townie" + i];
      curChar.avatar.nextFrame();
      curChar.interaction = "phrase";
   }
   loadHorses(0);
}
baseGround = 1630;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Diamond Plains Right";
roomNo = 401;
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
Townie1 = char1;
Townie2 = char2;
Townie3 = char3;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(3);
