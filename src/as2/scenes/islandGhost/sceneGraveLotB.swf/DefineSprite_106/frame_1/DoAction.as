function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16703704, 11416341, "open", "farmerBoy", 1, "sherpa", "Gtinfoil", "Gtinfoil", "policeman", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("ghost_turnedToNight"))
   {
      sharedContent.turnToNight();
      duskNight.gotoAndStop("night");
   }
   else
   {
      duskNight.gotoAndStop("dusk");
   }
   owl.onRollOver = function()
   {
      _root.useArrow();
   };
   owl.onPress = function()
   {
      owl.play();
      char1.action("score");
      char1.avatar.head.eyes.gotoAndStop("closed");
      _global.setTimeout(Delegate.create(this, HeardOwl), 500);
   };
   stopSwingHit.onEnterFrame = function()
   {
      if(this.hitTest(_root.camera.scene.char))
      {
         delete this.onEnterFrame;
         stopSwing = true;
      }
   };
   gateExit.targetFunction = function()
   {
      char.avatar.FunBrain_so.data.ghostMazeLoc = 2;
      char.exitRoom(gateExit);
   };
}
function init2()
{
   _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("closed");
   if(!char.avatar.checkEvent("ghost_spokenToTinFoil"))
   {
      char1.interaction = "phrase";
      char1.targetFunction = function()
      {
         _root.takeClick._visible = true;
         _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("open");
      };
      char1.talkyText = "Shh... I can hear the\nspirits whispering to me.";
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "Sometimes I can even hear them\nclimb from their graves.");
         char1.sayFunction = function()
         {
            char.avatar.completeEvent("ghost_spokenToTinFoil");
            _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("closed");
            Char1Chat();
            _root.camera.scene.char1.onPress();
            delete _root.camera.scene.char1.sayFunction;
            delete _root.camera.scene.char1.targetFunction;
            _root.takeClick._visible = false;
         };
      };
   }
   else
   {
      Char1Chat();
   }
}
function HeardOwl()
{
   if(heardOwl == false)
   {
      _root.manualSay(char1, "Yow! I heard the spirits!");
      heardOwl = true;
   }
   else
   {
      _root.manualSay(char1, "Woah! There it is again!");
   }
   char1.sayFunction = function()
   {
      char1.avatar.head.eyes.gotoAndStop("closed");
      delete Char1Chat.sayFunction;
   };
}
function Char1Chat()
{
   _root.camera.scene.char1.interaction = "chat";
   _root.camera.scene.char1.q1 = "Climb from their graves?";
   _root.camera.scene.char1.a1 = "Yes. At night I can sometimes hear them\nclawing through the earth.\nnot that you can hear that!";
   _root.camera.scene.char1.q2 = "This equipment sure looks fancy.";
   _root.camera.scene.char1.a2 = "Careful with that!\nThat's very sensitive equipment and\nyou can't possibly understand how it works.";
   _root.camera.scene.char1.q3 = "What's with the tin foil hat?";
   _root.camera.scene.char1.a3 = "You aren't concerned about\nradiofrequency electromagnetic radiation?\nWhat are you, nuts?";
   _root.camera.scene.char1.chatFunction1 = function()
   {
      _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("closed");
   };
   _root.camera.scene.char1.chatFunction2 = function()
   {
      _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("closed");
   };
   _root.camera.scene.char1.chatFunction3 = function()
   {
      _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("closed");
   };
   _root.camera.scene.char1.askFunction1 = function()
   {
      _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("open");
   };
   _root.camera.scene.char1.askFunction2 = function()
   {
      _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("open");
   };
   _root.camera.scene.char1.askFunction3 = function()
   {
      _root.camera.scene.char1.avatar.head.eyes.gotoAndStop("open");
   };
}
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
baseGround = 954;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "ghost_GraveLotB";
roomNo = 552;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
var heardOwl = false;
var stopSwing = false;
