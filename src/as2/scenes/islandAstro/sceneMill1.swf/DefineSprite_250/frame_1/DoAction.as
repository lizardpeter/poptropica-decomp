function init()
{
   if(char.avatar.checkItem(1009))
   {
      char3.talkyText = "Arturus is safe again,\nbut there's still a\nlot of cleanup to do!";
   }
   if(!char.avatar.checkEvent("usedManure"))
   {
      hoverShip._visible = false;
      delete hoverShip.onEnterFrame;
      hoverHit.id = null;
   }
   if(char.avatar.checkItem(112) || char.avatar.checkEvent("usedBowRope"))
   {
      item112._visible = false;
      item112.id = null;
   }
   if(char.avatar.checkItem(113) || char.avatar.checkEvent("usedManure"))
   {
      char1.talkyText = "Enjoy the manure!";
   }
   else
   {
      char1.sayFunction = function()
      {
         char1.sayFunction = null;
         char1.talkyText = "Enjoy the manure!";
         char.avatar.getItem(113);
         _root.pickedItem = 113;
         _root.popup("getcard.swf");
      };
   }
   if(char.avatar.checkEvent("madeRocket"))
   {
      merlin.removeMovieClip();
   }
   else if(char.avatar.checkEvent("gotMerlin"))
   {
      merlin.follow();
      merlin._x = char._x;
      merlin._y = char._y;
      checkFollow();
   }
   else if(char.avatar.checkEvent("foundMerlin"))
   {
      merlin._x = merlin.tX = 1100;
      merlin._y = merlin.tY = 1140;
      merlin.following = false;
      merlin.holdPosition = true;
      merlin.onRelease = function()
      {
         _root.manualSay(char, "He doesn't seem\ninterested in me.");
      };
      if(char.avatar.checkItem(115))
      {
         prepMerlin();
      }
   }
   else
   {
      merlin.removeMovieClip();
   }
   if(char._y < 500)
   {
      hatch._rotation = 70;
   }
   else
   {
      hatchExit._visible = false;
   }
   if(char.avatar.checkEvent("unlockedMill"))
   {
      moveWindmill();
      char2.a1 = "The wind's not blowing and\nthe river's not flowing.";
   }
   mudHit.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         _root.takeClick._visible = true;
         if(hoverShip._visible)
         {
            char.clickClipTarget(hoverHit);
         }
         else
         {
            char.clickClipTarget(escapeTarget);
         }
      }
   };
   hoverHit.targetFunction = escapeTarget.targetFunction = function()
   {
      _root.takeClick._visible = false;
      _root.manualSay(char, "I don't want to\nsink in that mud!");
   };
   hay1.onPress = hay2.onPress = bg.onPress;
   if(char.avatar.checkEvent("openedHideout"))
   {
      hay1._x -= 50;
      hay2._x += 50;
      openHideout();
   }
}
function init2()
{
   if(char.avatar.checkEvent("madeRocket"))
   {
      excalibur._visible = false;
      ufo._visible = false;
      ufoHit.id = null;
   }
   else
   {
      Bubble.onEnterFrame = function()
      {
         if(Math.abs(char._x - this._x) < 400 && Math.random() < 0.5)
         {
            bubbleCount++;
            bubble = this.duplicateMovieClip("bubble" + getNextHighestDepth(), getNextHighestDepth());
            bubble._x += Math.random() * 200 - 100;
            bubble._xscale = bubble._yscale = Math.random() * 50 + 50;
            bubble.onEnterFrame = function()
            {
               this._y -= 1;
               if(this._y < Bubble._y - 10)
               {
                  this.removeMovieClip();
               }
            };
         }
      };
   }
}
function moveWindmill()
{
   windmill.accel = 0;
   windmill.speed = 0;
   windmill.onEnterFrame = function()
   {
      this.speed += this.accel;
      this.speed *= 0.98;
      this._rotation += this.speed;
      if(char.currentHit != wp1 && char.currentHit != wp2 || Math.abs(wp1._x - char._x) < 20)
      {
         this.accel = 0;
      }
      hatch._rotation -= this.speed / 10;
      if(hatch._rotation < 0)
      {
         hatch._rotation = 0;
      }
      else if(hatch._rotation > 90)
      {
         hatch._rotation = 90;
      }
      if(hatch._rotation > 50)
      {
         hatchExit._visible = true;
      }
      else
      {
         hatchExit._visible = false;
      }
   };
   wp1.onEnterFrame = wp2.onEnterFrame = turnPlatforms;
}
function turnPlatforms()
{
   this._rotation += windmill.speed;
   if(this._rotation > 90 || this._rotation < -90)
   {
      this._rotation += 180;
   }
   if(Math.abs(this._rotation) > 60)
   {
      this.id = null;
      if(char.currentHit == this)
      {
         char.currentHit = null;
         char.ground = baseGround;
      }
   }
   else
   {
      this.id = "hit";
   }
   if(char.currentHit == this && Math.abs(this._x - char._x) > 20)
   {
      if(char._x < this._x)
      {
         windmill.accel = -0.05;
      }
      else
      {
         windmill.accel = 0.05;
      }
   }
}
function useKey()
{
   if(Math.abs(char._x - hideout._x) < 240 && !char.avatar.checkEvent("openedHideout"))
   {
      char.clickClipTarget(hideout);
      hideout.targetFunction = function()
      {
         openHideout();
         char.avatar.completeEvent("openedHideout");
      };
   }
   else
   {
      _root.manualSay(char, "There's nothing to use\nit with right here.");
   }
}
function openHideout()
{
   hideout.nextFrame();
   delete hideout.onRelease;
   delete hideout.onRollOver;
   hideoutExit._visible = true;
}
function prepMerlin()
{
   catchWait = 0;
   onEnterFrame = function()
   {
      if(mouse.free)
      {
         merlin.tX = mouse._x;
         merlin.tY = mouse._y;
         if(mouse.hitTest(merlin))
         {
            catchWait++;
            if(catchWait > 10)
            {
               _root.showSound("chomp", mouse._x, mouse._y, 2);
               mouse.removeMovieClip();
               catchWait = 0;
               onEnterFrame = function()
               {
                  catchWait++;
                  if(catchWait > 30)
                  {
                     delete onEnterFrame;
                     merlin.follow();
                     char.avatar.completeEvent("gotMerlin");
                     checkFollow();
                     char.avatar.deleteItem(115);
                     _root.manualSay(char, "I think I've made\na new friend!");
                     merlin.holdPosition = false;
                     merlin.onRelease = merlin.clickMerlin;
                  }
               };
            }
         }
      }
      else
      {
         catchWait = 0;
         merlin.tX = 1100;
         merlin.tY = 1140;
      }
   };
}
function checkFollow()
{
   createEmptyMovieClip("merlinCheck", getNextHighestDepth());
   merlinCheck.onEnterFrame = function()
   {
      if(char._x < 300)
      {
         merlin.following = false;
         merlin.tX = 400;
      }
      else
      {
         merling.following = true;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 6710886, "squint", "rat", "acne", "astroManure", "bald", "astroManure", "astroManure", 1, "manureShovel", "astroManure", "astroManure");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 9525299, "squint", "fisherman", "astroFarmer", 1, "bald", "astroFarmer", "astroFarmer", "hay", "pitchfork", 1, "astroFarmer");
   char2.avatar.nextFrame();
   char3.createNPC(50, 50, 0, 0, "specific", 1, null, 16375223, 15383296, "open", 14, "beardMed2", 1, "astroPes1", "astroPes1", "astroManure", 1, 1, 1, "astroPes1");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, null, 14851698, 0, "squint", 19, 1, 1, "astroPes2", "astroPes2", "astroPes2", 1, 1, 1, "astroPes2");
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1500;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4355;
upLimit = 0;
downLimit = 1506;
roomName = "Mill Exterior";
roomNo = 183;
hasItems = false;
createEmptyMovieClip("merlin", getNextHighestDepth());
merlin.loadMovie("popups/merlin.swf");
ufo.onRollOver = _root.useArrow;
ufo.onRelease = function()
{
   char.clickClipTarget(this);
};
ufo.targetFunction = function()
{
   _root.popup("astro_ufo.swf", true);
};
hideoutExit._visible = false;
hideout.onRollOver = _root.useArrow;
hideout.onRelease = function()
{
   hideout.targetFunction = function()
   {
      _root.manualSay(char, "It's locked!");
   };
   char.clickClipTarget(this);
};
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 4;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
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
