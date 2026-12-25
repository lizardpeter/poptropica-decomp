function init()
{
   char4.sayFunction = function()
   {
      char4.interaction = "chat";
      _root.showChat(char);
      _root.loadChat(char4);
      char4.sayFunction = null;
   };
   if(!char.avatar.checkEvent("madeRocket"))
   {
      rocketExit._visible = false;
      rocket._visible = false;
   }
   if(char.avatar.checkEvent("allowedRocket"))
   {
      consoleTarget.targetFunction = function()
      {
         _root.popup("astro_rocket.swf");
         if(!char.avatar.checkEvent("madeRocket"))
         {
            char.avatar.completeEvent("madeRocket");
         }
      };
      char1.talkyText = "Well, I guess if the boss\nsays it's OK, it's OK.";
   }
   if(char.avatar.checkEvent("madeRocket"))
   {
      merlin.removeMovieClip();
   }
   else
   {
      merlin._x = char._x;
      merlin._y = char._y;
   }
}
function init2()
{
   if(char._x < 500)
   {
      _root.sendSceneVisit();
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 10)
         {
            delete onEnterFrame;
            _root.manualSay(char, "Oops... Say goodbye\nto Excalibur.");
         }
      };
   }
}
function resetRocket()
{
   rocket._visible = true;
   rocketExit._visible = true;
   rocket.resetting = true;
   rocket.gotoAndStop(2);
   char1.talkyText = "Good luck out there!\nTeleport back here if\nyour shields get low.";
   _root.manualSay(char1, char1.talkyText);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6930983, 4092438, "squint", 2, "astroAlien", 1, "astroAlien6", "astroZone", "astroZone", 1, 1, 1, "astroZone");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, null, 6930983, 4092438, "open", "teethGrin1", "astroAlien", 1, "astroAlien1", "astroAlien1", "astroAlien1", 1, 1, 1, "astroAlien");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 0, null, 6930983, 4092438, "open", "astroAlien2", "astroAlien", 1, "astroAlien2", "astroAlien2", "astroAlien2", 1, 1, 1, "astroAlien");
   char3.avatar.nextFrame();
   char4.createNPC(50, 100, 0, 0, "specific", 1, null, 6930983, 4092438, "squint", 16, "astroAlien", 1, "astroAlien3", "astroAlien3", "astroAlien3", 1, 1, 1, "astroAlien");
   char4.avatar.nextFrame();
   rocket.nextFrame();
}
baseGround = 1509;
gravity = 0.8;
leftLimit = 0;
rightLimit = 3773;
upLimit = 0;
downLimit = 1578;
roomName = "Astrozone Exterior";
roomNo = 162;
hasItems = false;
createEmptyMovieClip("merlin", getNextHighestDepth());
merlin.loadMovie("popups/merlin.swf");
console.onRollOver = _root.useArrow;
console.onRelease = function()
{
   char.clickClipTarget(consoleTarget);
};
consoleTarget.targetFunction = function()
{
   _root.manualSay(char1, char1.talkyText);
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
