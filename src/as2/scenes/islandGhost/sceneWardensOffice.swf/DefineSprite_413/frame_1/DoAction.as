function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 5257770, "squint", "rat", "grandpa", "mtPoliceman", 1, "mtPoliceman", "mtPoliceman", 1, "mtPoliceman", 1, "mtPoliceman");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 5257770, "squint", "rat", "grandpa", "mtPoliceman", 1, "mtPoliceman", "mtPoliceman", 1, "mtPoliceman", 1, "mtPoliceman");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char.avatar.FunBrain_so.data.curPrisonFloor = 7;
   myGhost._visible = false;
   char2._visible = false;
   delete char2.onPress;
   delete char2.onRelease;
   delete char2.onRollOver;
   if(char.avatar.checkEvent("ghost_sawPrisoner"))
   {
      char1.phantom(0, 16711935);
      char1.enabled = false;
      char1._visible = false;
      chair2D.gotoAndStop(1);
   }
   else if(char.avatar.checkEvent("ghost_talkedWarden"))
   {
      char1.phantom(40, 16711935);
      char1.interaction = "phrase";
      char1.talkyText = "Find Prisoner 24601.";
      chair2D.gotoAndStop(1);
      char1.isGhost = true;
      sharedContent.ghosts = [char1];
   }
   else
   {
      char1.phantom(0, 16711935);
      char1.enabled = false;
      char1._visible = false;
      myGhost.isGhost = true;
      platebuns.onRollOver = _root.useArrow;
      platebuns.onRelease = function()
      {
         char.clickClipTarget(platebuns);
         this.targetFunction = function()
         {
            delete this.targetFunction;
            _root.manualSay(char, "I wonder if ghosts can eat food.");
         };
      };
   }
}
function init2()
{
}
function useHeatVision()
{
   _root.camera.scene.sharedContent.startHeatVision();
   myGhost._alpha = 100;
}
function stopHeatVisionFunction()
{
   myGhost._alpha = 0;
}
baseGround = 440;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "GhostWardensOffice";
roomNo = 556;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
useBuns = function()
{
   char.clickClipTarget(hitclip);
   hitclip.targetFunction = function()
   {
      char._xscale = -char.charScale;
      _root.pickedItem = bunsNum;
      char.avatar.deleteItem(bunsNum);
      _root.giveTarget = char2;
      _root.popup("givecard.swf");
      char2.giveFunction = function()
      {
         _root.takeClick._visible = true;
         platebuns.gotoAndStop(2);
         panChar = chair2D;
         doLean = true;
      };
   };
};
showChar = function()
{
   char1._visible = true;
   this.onEnterFrame = function()
   {
      if(char1._alpha < 40)
      {
         char1._alpha += 5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
};
moveCamera = function()
{
   panChar = hitclip2;
   footprints.play();
   this.onEnterFrame = function()
   {
      hitclip2._x -= 5;
      if(hitclip2._x <= 1100)
      {
         delete this.onEnterFrame;
         panChar = char;
         platebuns.gotoAndPlay(3);
      }
   };
};
eatBuns = function()
{
   showChar();
   _root.manualSay(char1, "You are not Prisoner 24601.");
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(char, "I’m not. Who’s that?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char1, "See for yourself.");
         char1.sayFunction = function()
         {
            delete this.sayFunction;
            _root.pickedItem = mugShotNum;
            char.avatar.getItem(mugShotNum);
            _root.popup("getcard.swf");
            getFunction = function()
            {
               delete getFunction;
               _root.manualSay(char1, "He was the only man to escape\nfrom this prison. When I saw\nthe hole he’d dug in his cell,\nI covered it up, fearing that\nmy error would bring shame\nto this institution.");
               char1.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(char, "So, what happened?");
                  char.sayFunction = function()
                  {
                     delete this.sayFunction;
                     _root.manualSay(char1, "The truth became known, and the\nprison was shut down. Now I\nhaunt these walls forever,\nunable to be free until his\nwhereabouts are discovered.");
                     char1.sayFunction = function()
                     {
                        delete this.sayFunction;
                        _root.takeClick._visible = false;
                        char1.enabled = true;
                        char1.interaction = "phrase";
                        char1.talkyText = "Find Prisoner 24601.";
                        char.avatar.completeEvent("ghost_talkedWarden");
                        myGhost.isGhost = false;
                        myGhost._visible = false;
                        char1.isGhost = true;
                        sharedContent.ghosts = [char1];
                     };
                  };
               };
            };
         };
      };
   };
};
