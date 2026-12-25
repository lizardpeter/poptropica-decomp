function init()
{
   if(char.avatar.checkEvent("gotCat") || char.avatar.checkEvent("returnedCat"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char4);
      startCat = null;
   }
   else if(char.avatar.checkEvent("filledMilkBowl"))
   {
      milkBowl.gotoAndStop("end");
      filledMilk = true;
   }
   else if(char.avatar.checkItem(45) || char.avatar.checkItem(47))
   {
      milkBowl._visible = false;
   }
   else
   {
      milkBowl.onEnterFrame = function()
      {
         if(this.hit.hitTest(char.hit))
         {
            delete this.onEnterFrame;
            this._visible = false;
            char.avatar.getItem(45);
            _root.pickedItem = 45;
            _root.popup("getcard.swf");
         }
      };
   }
}
function init2()
{
   if(char.avatar.checkItem(47))
   {
      _root.takeClick._visible = true;
      placeTarget.targetFunction = function()
      {
         char.action("place");
      };
      char.clickClipTarget(placeTarget);
   }
}
function placeFunction()
{
   char.avatar.deleteItem(47);
   milkBowl._visible = true;
   milkBowl.gotoAndStop("end");
   filledMilk = true;
   _root.takeClick._visible = false;
   char.avatar.completeEvent("filledMilkBowl");
}
function startCat()
{
   catStarted = true;
   onEnterFrame = function()
   {
      catWait++;
      if(catWait > 20)
      {
         catWait = 0;
         char1.setMask(catMask);
         char1._visible = true;
         char1.clickTarget(230, 300);
         char1.up();
         onEnterFrame = function()
         {
            catWait++;
            if(catWait > 31)
            {
               catWait = 0;
               char1.setMask(null);
               onEnterFrame = catMovement;
            }
         };
      }
   };
}
function catMovement()
{
   delX = char1._x - char._x;
   delY = char1._y - char._y;
   if(Math.abs(delX) < 150 && Math.abs(delY) < 200 && !char1.jumping)
   {
      catWait++;
      if(catWait > 93 && !filledMilk)
      {
         catWait = 0;
         _root.showStaticInfo("Looks like you'll need to\nthink of some other way to catch\nthis cat. Maybe you should figure\nit out and come back later!", 320, 70);
      }
      char1.maxSpeed = char1.runMaxSpeed;
      if(delX > 0 && char1._x < rightLimit - 300)
      {
         char1.clickTarget(char1._x + 400, char1._y - 100);
         if(Math.abs(char1.speed) > 12)
         {
            char1.up();
         }
      }
      else if(delX < 0 && char1._x > leftLimit + 300)
      {
         char1.clickTarget(char1._x - 400, char1._y - 100);
         if(Math.abs(char1.speed) > 12)
         {
            char1.up();
         }
      }
      else
      {
         char1.clickTarget(rightLimit / 2, char1._y);
      }
   }
   else if(!char1.jumping)
   {
      char1.maxSpeed = char1.walkMaxSpeed;
      char1.targetY = char1._y;
   }
   else if(char1.speed == 0)
   {
      char1.clickTarget(Math.random() * rightLimit, char1._y);
   }
   if(filledMilk && char1._x < 780 && char1._y > 600)
   {
      delete onEnterFrame;
      char1.canDrop = true;
      char1.clickClipTarget(milkTarget);
      milkTarget.targetFunction = function()
      {
         char1._xscale = char1.charScale;
         onEnterFrame = function()
         {
            if(char._x < 900 && char._y > 700)
            {
               _root.takeClick._visible = true;
               char.mouseFollow = false;
               useTargetControl = true;
               char.clickTarget(760, baseGround);
               delete onEnterFrame;
               char.avatar.completeEvent("gotCat");
               char1.action("drink");
               milkBowl.gotoAndPlay("end");
            }
         };
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(400, 400, 0, 0, "specific", 1, null, 12562059, 12562059, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 80;
   char1.Static = true;
   char1.checkHits = true;
   char1.isChar = true;
   char1._visible = false;
   char1.interaction = "none";
   _root.nextFrame();
}
baseGround = 1010;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1442;
upLimit = 0;
downLimit = 1062;
roomName = "The Farm House";
roomNo = 81;
hasItems = false;
catWait = 0;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("creature.swf", char1);
Chars.push(char1);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
