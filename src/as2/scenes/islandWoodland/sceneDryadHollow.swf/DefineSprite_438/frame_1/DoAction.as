function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
}
function init2()
{
   fallHit.onEnterFrame = function()
   {
      if(this.hitTest(char))
      {
         delete fallHit.onEnterFrame;
         ReloadScene("You have fallen!  Try using the dryads to your advantage.");
      }
   };
   flyHit.onEnterFrame = function()
   {
      if(this.hitTest(char))
      {
         delete flyHit.onEnterFrame;
         ReloadScene("Don't let the dryads carry you away!  Shake the mouse over the dryads to scare them off.");
      }
   };
   if(_root.char.avatar.checkItem(rune1Num))
   {
      rune._visible = false;
      encounterHit.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete encounterHit.onEnterFrame;
            delete encounterHit2.onEnterFrame;
            dHolder.SpawnDryads(15);
         }
         if(char._x < 4875 && char._x > 940)
         {
            delete encounterHit.onEnterFrame;
            delete encounterHit2.onEnterFrame;
            dHolder.SpawnDryads(15);
         }
      };
      encounterHit2.onEnterFrame = function()
      {
         if(this.hitTest(char))
         {
            delete encounterHit.onEnterFrame;
            delete encounterHit2.onEnterFrame;
            dHolder.SpawnDryads(15);
            char.avatar.gotoAndPlay("tremble");
         }
      };
   }
   else
   {
      rune.onRollOver = _root.useArrow;
      rune.onRelease = function()
      {
         char.clickClipTarget(rune);
      };
      rune.targetFunction = function()
      {
         rune._visible = false;
         char.avatar.getItem(rune1Num);
         _root.pickedItem = rune1Num;
         _root.popup("getcard.swf");
      };
      getFunction = function()
      {
         delete this.getFunction;
         dHolder.SpawnDryads(15);
      };
   }
   dHolder.emitter = emitter1;
   dHolder.target = char;
}
function DryadAttach()
{
   dryadsAttached++;
   char.onRollOver = _root.useArrow;
   char.vSpeed = -7;
   AlterGravity();
}
function DryadOff()
{
   if(dryadsAttached > 0)
   {
      dryadsAttached--;
   }
   if(dryadsAttached <= 0)
   {
      delete char.onRollOver;
   }
   AlterGravity();
}
function AlterGravity()
{
   if(1.5 - 0.2 * dryadsAttached > -0.2)
   {
      gravity = 1.5 - 0.2 * dryadsAttached;
   }
   if(-26 + 1 * dryadsAttached < -18)
   {
      char.highJump = -26 + 0.5 * dryadsAttached;
   }
   if(-12 + 1 * dryadsAttached < -8)
   {
      char.minJump = -12 + 1 * dryadsAttached;
   }
   if(20 - 4 * dryadsAttached > 4)
   {
      char.runMaxSpeed = 20 - 4 * dryadsAttached;
   }
   if(dryadsAttached > 0)
   {
      char.slowSpin = 0;
      char.fastSpin = 0;
   }
   else
   {
      char.slowSpin = 12;
      char.fastSpin = 24;
   }
}
function ReloadScene($reason)
{
   loseText = $reason;
   retryText = "TRY AGAIN";
   quitText = "GIVE UP";
   cantQuit = true;
   doRetry = function()
   {
      char.loadScene(_root.desc, 94, 777, _root.island);
   };
   doQuit = function()
   {
      char.loadScene("Construction", 5000, 2048, _root.island);
   };
   _root.popup("Woodland/loseScreen.swf");
}
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
baseGround = 2000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "DryadHollow";
roomNo = 622;
var dryadsAttached = 0;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
