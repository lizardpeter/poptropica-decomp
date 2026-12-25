function init()
{
   if(char.avatar.checkItem(1009))
   {
      char1.talkyText = "Thank you, brave knight!";
      char2.talkyText = "You've brought the\nprincess back to us!";
      char3.talkyText = "Your bravery is unmatched!";
      char4.talkyText = "Thank you for your service.";
      char5.talkyText = "Mordred has dishonored us all!";
   }
   else if(char.avatar.checkItem(116))
   {
      char5.talkyText = "Mordred lives!";
   }
   if(char.avatar.checkItem(118))
   {
      char5.sayFunction = function()
      {
         _root.takeClick._visible = true;
         _root.pickedItem = 118;
         _root.popup("givecard.swf");
         _root.giveTarget = char5;
      };
      char5.giveFunction = function()
      {
         _root.trc("gave");
         _root.manualSay(char5, "I can see you are a member\nof the Order. Here's the\nnew password for entrance.");
         char5.sayFunction = function()
         {
            char5.sayFunction = null;
            char.avatar.deleteItem(118);
            char.avatar.getItem(116);
            _root.pickedItem = 116;
            _root.popup("getcard.swf");
            _root.takeClick._visible = false;
            char5.talkyText = "Mordred lives!";
         };
         char5.giveFunction = null;
      };
   }
   if(char.avatar.checkEvent("usedManure"))
   {
      hoverShip._visible = false;
   }
   if(char.avatar.checkEvent("unlockedMill"))
   {
      lock._rotation = 20;
      ropeHit._y += 45;
      rope._y += 45;
   }
   else
   {
      ropeHit.tY = ropeHit._y + 45;
      ropeHit.onEnterFrame = function()
      {
         if(char.currentSpecialHit == this)
         {
            if(this._y < this.tY - 1)
            {
               this.speed = (this.tY - this._y) / 8;
               this._y += this.speed;
               rope._y += this.speed;
               char._y += this.speed;
               lock._rotation += (20 - lock._rotation) / 8;
            }
            else
            {
               delete this.onEnterFrame;
               char.avatar.completeEvent("unlockedMill");
            }
         }
      };
   }
   char4.avatar.gotoAndPlay("sit");
   char4.avatarStartY += 20;
}
function init2()
{
}
function useManure()
{
   if(char._y < 380)
   {
      hoverTarget.targetFunction = function()
      {
         char.avatar.completeEvent("usedManure");
         char._xscale = char.charScale;
         _root.pickedItem = 113;
         char.avatar.deleteItem(113);
         _root.popup("givecard.swf");
         _root.giveTarget = char;
         char.giveFunction = function()
         {
            hoverShip.runEngines();
            _root.takeClick._visible = true;
         };
      };
      char.clickClipTarget(hoverTarget);
   }
   else
   {
      _root.manualSay(char, "I don't see any reason\nto use it right here.");
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, null, 14851698, 4338204, "open", 1, 1, 1, "astroGossip4", "astroGossip4", "astroManure", 1, 1, 1, "astroGossip3");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 16375223, 15383296, "open", 9, 1, 1, "astroGossip2", "astroGossip2", "astroGossip2", 1, 1, 1, "astroGossip2");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 16769649, 4338204, "open", "fastFood", "acne", 1, "astroGossip3", "astroGossip3", "astroGossip3", 1, 1, 1, "astroGossip3");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 15257772, 14254626, "squint", 7, "freckles", 1, "astroGossip1", "astroGossip1", "astroGossip1", 1, 1, 1, "astroGossip1");
   char4.avatar.nextFrame();
   char4._xscale *= -1;
   char5.createNPC(0, 0, 0, 0, "specific", 0, null, 16777215, 0, "squint", 19, "bangs4", 1, "astroGossip5", "astroGossip5", "astroGossip5", 1, 1, "astroCult", "astroGossip5");
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1610;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1110;
upLimit = 0;
downLimit = 1642;
roomName = "Mill 2";
roomNo = 184;
hasItems = false;
hoverShip.onRollOver = _root.useArrow;
hoverShip.onRelease = function()
{
   char.clickClipTarget(hoverTarget);
};
hoverTarget.targetFunction = function()
{
   _root.manualSay(char, "It doesn't seem to be working.\nIt probably needs something\nto power it.");
   char._xscale = char.charScale;
};
_root.makeBackground();
var Chars = new Array();
numChars = 5;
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
