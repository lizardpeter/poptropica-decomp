function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function init()
{
   _root.checkNPCFriend(char4);
   setStart();
   if(!char.avatar.checkEvent("japan_shopClosed"))
   {
      window.onEnterFrame = function()
      {
         if(Math.abs(char._x - window._x) < 300)
         {
            window.play();
            char.avatar.completeEvent("japan_shopClosed");
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      window.gotoAndStop("closed");
   }
   if(!char.avatar.checkEvent("japan_brokeTire"))
   {
      bd.attachMovie("tireSwing", "tireSwing", bd.getNextHighestDepth());
      bd.tireSwing._x = 4520;
      bd.tireSwing._y = 967;
      bd.tireSwing._xscale = bd.tireSwing._yscale = 85;
      bd.tireSwing.blendMode = "darken";
   }
   checkTirePush();
}
function init2()
{
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "You won’t find much open\nin Frog Creek at this hour.\nIt’s almost suppertime!";
   char2.interaction = "phrase";
   char2.talkyText = "Brr… the wind gets so chilly\nthis time of year.";
   char3.targetFunction = function()
   {
      _root.manualSay(char3, "grrrrrrrrr");
      char5.avatar.mouthFrame = "pPirateGuy1";
      char5.avatar.head.mouth.gotoAndStop("pPirateGuy1");
      char5.avatar.meanEyes();
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 9531728, 0, "casual", "leo", "sideBurns", 1, 10, "dadChar1", "skullNavigator", 1, 1, "rowBoatMan", "MTHshopkeeper");
   char1.avatar.nextFrame();
   char2.createNPC(50, 50, 0, 0, "specific", 0, "undefined", 16506822, 16430648, "casual", "wwRuby", 1, 1, "MTHwoman", "distressedMom", 3, 1, 1, "MTHwoman", "MTHwoman");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, "null", 14278113, 13808465, "squint", "sponsorBarbieGGdog3", "sponsorCDdog", "sponsorBarbieGGdog1", "bald", "sponsorBarbieGGdog4", 1, "sponsorCDdog", 1, 1, 1);
   char3.avatar.nextFrame();
   char3._xscale = char3._yscale = char3.charScale = 75;
   char3.interaction = "none";
   _root.blankNPC(char4);
   _root.nextFrame();
}
function adPrep()
{
}
function checkTirePush()
{
   if(char.avatar.FunBrain_so.data.tireScene == "main")
   {
      tire_mc._x = char.avatar.FunBrain_so.data.tireXpos;
      if(tire_mc._x > 5393)
      {
         tire_mc._x = 5393;
      }
      if(tire_mc._x < 140)
      {
         tire_mc._x = 140;
      }
      tire_mc._y = 1316.4;
      tire_mc.onEnterFrame = dotire_mc;
   }
   else if(char.avatar.FunBrain_so.data.pushingTire == true)
   {
      if(char.avatar.FunBrain_so.data.tireScene == "backyard")
      {
         char.avatar.FunBrain_so.data.tireScene = "main";
         tire_mc._x = 5393;
      }
      else if(char.avatar.FunBrain_so.data.tireScene == "woods")
      {
         char.avatar.FunBrain_so.data.tireScene = "main";
         tire_mc._x = 180;
      }
      else if(char.avatar.FunBrain_so.data.tireScene == "adscene")
      {
         char.avatar.FunBrain_so.data.tireScene = "main";
         tire_mc._x = 180;
      }
      tire_mc._y = 1316.4;
      tire_mc.onEnterFrame = dotire_mc;
   }
   else
   {
      tire_mc._y = 1500;
      setHitsPositions();
   }
}
function dotire_mc()
{
   var _loc1_ = tire_mc._x - char._x;
   if(Math.abs(_loc1_) < tire_mc.radius + 10 && char._y >= baseGround - 5)
   {
      if(Math.abs(_loc1_) < MIN_DIST)
      {
         if(_loc1_ < 0)
         {
            _loc1_ = -MIN_DIST;
         }
         else
         {
            _loc1_ = MIN_DIST;
         }
         char._x = tire_mc._x - _loc1_;
      }
      tire_mc.vx += 45 / _loc1_;
      tire_mc.omega += 45 / _loc1_ / tire_mc.radius;
      char.avatar.FunBrain_so.data.pushingTire = true;
   }
   else
   {
      char.avatar.FunBrain_so.data.pushingTire = false;
   }
   tire_mc.image._rotation += tire_mc.omega / RAD_PER_DEG;
   tire_mc.omega *= 0.91;
   tire_mc.vx *= 0.9;
   tire_mc._x += tire_mc.vx;
   if(MAX_TIRE_XPOS)
   {
      if(tire_mc._x > MAX_TIRE_XPOS)
      {
         tire_mc._x = MAX_TIRE_XPOS;
      }
   }
   if(tire_mc._x < 10)
   {
      char.avatar.FunBrain_so.data.pushingTire = true;
   }
   if(tire_mc._x > 5530)
   {
      char.avatar.FunBrain_so.data.pushingTire = true;
   }
   char.avatar.FunBrain_so.data.tireXpos = tire_mc._x;
   setHitsPositions();
}
function setHitsPositions()
{
   sp0._x = tire_mc._x + 0.75;
   sp0._y = tire_mc._y - 33.55;
   sp1._x = tire_mc._x + 24.35;
   sp1._y = tire_mc._y - 24.05;
   sp2._x = tire_mc._x - 25.95;
   sp2._y = tire_mc._y - 24.55;
}
baseGround = 1368;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 442;
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
passportNum = 317;
medalNum = 1019;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var RAD_PER_DEG = 0.017453292519943295;
var MIN_DIST = 45;
char3.isCreature = true;
_root.loadSceneChars(4);
