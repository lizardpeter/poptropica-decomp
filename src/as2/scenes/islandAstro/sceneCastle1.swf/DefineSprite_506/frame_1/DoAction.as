function init()
{
   if(char.avatar.checkItem(1009))
   {
      char1.talkyText = "Thank you, brave knight!";
      char2.talkyText = "You've brought the\nprincess back to us!";
      char3.talkyText = "Your bravery is unmatched!";
      char4.talkyText = "Thank you for your service.";
   }
   doorExit._visible = false;
   doorHit.id = null;
   if(!char.avatar.checkEvent("madeRocket"))
   {
      rocketExit._visible = false;
      rocket._visible = false;
   }
   if(char.avatar.checkEvent("reachedPrincessDoor"))
   {
      attachRope();
      bow.nextFrame();
      missile._x = 680;
      missile._y = 1026;
      missile._rotation = -20;
      missile.land();
      missile.nextFrame();
   }
   else if(char.avatar.checkEvent("usedBowRope"))
   {
      attachRope();
   }
   else
   {
      bow.rope._visible = false;
      missile.rope._visible = false;
      if(char.avatar.checkItem(112))
      {
         char3.talkyText = "What are you going to\ndo with that rope?";
      }
   }
}
function init2()
{
}
function useRope()
{
   if(Math.abs(char._x - bow._x) < 270 && char._y < 1260)
   {
      char.clickClipTarget(bowTarget);
   }
   else
   {
      _root.manualSay(char, "There's nothing to do\nwith it right here.");
   }
}
function attachRope()
{
   bow.rope._visible = true;
   missile.rope._visible = true;
   missile.roped = true;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16770993, 9525299, "squint", 14, 1, "astroGuard1", 1, "astroGuard1", "astroGuard1", 1, "axe", "astroGuard1", "astroGuard1");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 0, null, 14851698, 4338204, "open", "astroRoyal1", "astroRoyal1", 1, "astroRoyal1", "astroRoyal1", "astroRoyal1", "astroRoyal1", 1, "astroRoyal1", "astroRoyal1");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 4338204, "open", "rat", "shadow2", "astroGuard2", 1, "astroGuard2", "astroGuard2", 1, "vikingSpear", "astroGuard2", "astroGuard2");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", "astroGuard1", 1, "astroGuard1", 1, "astroGuard1", "astroGuard1", 1, "axe", "astroGuard1", "astroGuard1");
   char4.avatar.nextFrame();
   rocket.nextFrame();
}
baseGround = 1810;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3185;
upLimit = 0;
downLimit = 1868;
roomName = "Castle";
roomNo = 164;
hasItems = false;
bowTarget.targetFunction = function()
{
   char.avatar.deleteItem(112);
   _root.pickedItem = 112;
   _root.popup("givecard.swf");
   _root.giveTarget = char;
   char.giveFunction = function()
   {
      char.avatar.completeEvent("usedBowRope");
      attachRope();
   };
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
