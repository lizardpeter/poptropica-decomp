function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content", fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   doRandomLightning = false;
   sharedContent.raining = false;
   if(char.avatar.checkItem(garlicNum))
   {
      garlic._visible = false;
   }
   else
   {
      garlic.funcName = "itemHit";
      garlic.item = garlicNum;
      garlic.id = "hit";
      garlic.onRollOver = _root.useArrow;
      garlic.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkItem(notebookNum))
   {
      notebook._visible = false;
   }
   else
   {
      notebook.funcName = "itemHit";
      notebook.item = notebookNum;
      notebook.id = "hit";
      notebook.onRollOver = _root.useArrow;
      notebook.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkEvent("vampire_cannonDumbwaiter"))
   {
      if(char.avatar.checkEvent("vampire_turnedCrank"))
      {
         dumbwaiter.gotoAndStop("end");
      }
      else
      {
         dumbwaiter.lever.onRollOver = function()
         {
            _root.useArrow();
         };
         dumbwaiter.lever.onPress = function()
         {
            dumbwaiter.gotoAndPlay(2);
            char.avatar.completeEvent("vampire_turnedCrank");
            delete this.onPress;
            delete this.onRollOver;
         };
      }
   }
   else if(!char.avatar.checkEvent("vampire_turnedCrank"))
   {
      dumbwaiter.lever.onRollOver = function()
      {
         _root.useArrow();
      };
      dumbwaiter.lever.onPress = function()
      {
         _root.manualSay(char, "No point in raising\nthe dumbwaiter with\nnothing in it.");
      };
   }
   if(char.avatar.checkEvent("vampire_wiltedWolfsbane"))
   {
      wolfsbane.gotoAndStop("wilted");
      setupWolfsbane();
   }
   else
   {
      wolfsbane.onRollOver = _root.useArrow;
      wolfsbane.onRelease = function()
      {
         _root.manualSay(char, "I need to warm this\nwolfsbane... but how?");
      };
   }
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      savedWindowF = window.onRelease;
      savedDoorF = walkwayDoor.onRelease;
      window.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      walkwayDoor.onRelease = function()
      {
         day2content.ExitBat(this);
      };
   }
   else
   {
      microscope.onRollOver = _root.useArrow;
      microscope.onRelease = function()
      {
         _root.popup("Vampire/chemistryGame.swf", true, true);
      };
      samovar.onRollOver = _root.useArrow;
      samovar.onRelease = runSamovar;
   }
   char.avatar.createEmptyMovieClip("tomatoHead", char.avatar.getNextHighestDepth());
   char.avatar.tomatoHead._alpha = 0;
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = new Object();
   _loc4_.addListener(_loc3_);
   _loc4_.loadClip("scenes/islandVampire/assets/tomatoHead.swf", char.avatar.tomatoHead);
   _loc3_.onLoadInit = function()
   {
      tomatoHeadLoaded = true;
   };
}
function init2() /*: 2 */
{
   var splashCounter = 0;
   puddle.onEnterFrame = function()
   {
      if(char._y == baseGround && (char.charState == "run" || char.charState == "skid"))
      {
         if(char._x > puddle._x && char._x < puddle._x + puddle._width)
         {
            if(splashCounter % 3 == 0)
            {
               _loc1_ = puddle.attachMovie("Splash", "splash" + puddle.getNextHighestDepth(), puddle.getNextHighestDepth());
               _loc1_._x = char._x - puddle._x;
               _loc1_._y = baseGround - puddle._y;
            }
            splashCounter++;
         }
      }
   };
}
function wiltWolfsbane()
{
   wolfsbane.gotoAndPlay("wilt");
   char.avatar.completeEvent("vampire_wiltedWolfsbane");
}
function setupWolfsbane()
{
   if(char.avatar.checkItem(wolfsbaneNum))
   {
      wolfsbane._visible = false;
   }
   else
   {
      wolfsbane.funcName = "itemHit";
      wolfsbane.item = wolfsbaneNum;
      wolfsbane.id = "hit";
      wolfsbane.onRollOver = _root.useArrow;
      wolfsbane.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function runSamovar()
{
   waterSpray.startSpray();
   char.clickClipTarget(samovarTarget);
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   char.airControl = false;
   samovarTarget.targetFunction = function()
   {
      _root.manualSay(char, "I feel a little woozy…");
      char.sayFunction = function()
      {
         var wait = 0;
         char.action("proud");
         samovar.onEnterFrame = function()
         {
            wait++;
            char.speed += Math.random() * 4 - 2;
            char._rotation += Math.random() * 8 - 4;
            if(wait > 20)
            {
               _root.takeClick._visible = false;
               runTomatoHead();
               delete this.onEnterFrame;
            }
         };
         delete this.sayFunction;
      };
   };
   delete samovar.onRelease;
   delete samovar.onRollOver;
}
function runTomatoHead()
{
   char.mouseFollow = true;
   char.airControl = true;
   char.avatar.head._alpha = 0;
   char.avatar.hair._alpha = 0;
   char.avatar.tomatoHead._alpha = 100;
   var wait = 0;
   this.onEnterFrame = function()
   {
      char.avatar.tomatoHead._x = char.avatar.head._x;
      char.avatar.tomatoHead._y = char.avatar.head._y;
      if(c2.hitTest(char._x + _root._x + _root.camera._x, char._y + _root._y - 100, true))
      {
         char.vSpeed += 2;
      }
      else if(c1.hitTest(char._x + _root._x + _root.camera._x, char._y + _root._y - 100, true))
      {
         char.vSpeed += 2;
      }
      else
      {
         char.vSpeed -= 1.7;
         if(char.vSpeed > 4)
         {
            char.vSpeed = 4;
         }
      }
      if(_xmouse < char._x)
      {
         char._xscale = 100;
      }
      else
      {
         char._xscale = -100;
      }
      char.ground = baseGround + 10;
      char.currentHit = null;
      wait++;
      if(wait > 300)
      {
         char.ground = baseGround;
         char.mouseFollow = false;
         char.airControl = false;
         char.avatar.head._alpha = 100;
         char.avatar.hair._alpha = 100;
         char.avatar.tomatoHead._alpha = 0;
         samovar.onRollOver = _root.useArrow;
         samovar.onRelease = runSamovar;
         delete this.onEnterFrame;
      }
   };
}
function getSyringe()
{
   if(!char.avatar.checkItem(syringeNum))
   {
      _root.pickedItem = syringeNum;
      _root.popup("getcard.swf");
      char.avatar.getItem(syringeNum);
   }
}
baseGround = 592;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Laboratory";
roomNo = 612;
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var savedWindowF;
var savedDoorF;
var tomatoHeadLoaded = false;
