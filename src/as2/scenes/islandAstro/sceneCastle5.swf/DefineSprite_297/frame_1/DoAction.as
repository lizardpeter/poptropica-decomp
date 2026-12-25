function init()
{
   if(char.avatar.checkItem(1009))
   {
      char1.talkyText = "Thank you, brave knight!";
      char2.talkyText = "We honor your service!";
      char3.talkyText = "Your bravery is unmatched!";
   }
   if(char.avatar.checkItem(123))
   {
      item123._visible = false;
      item123.id = null;
      delete item123.onEnterFrame;
   }
   if(char.avatar.checkItem(120))
   {
      item120._visible = false;
      item120.id = null;
   }
   if(char.avatar.checkItem(125))
   {
      brick.onRollOver = _root.useArrow;
      brick.onRelease = function()
      {
         char.clickClipTarget(brickTarget);
      };
      brickTarget.targetFunction = function()
      {
         openFloor();
      };
   }
}
function init2()
{
   if((char.avatar.checkItem(114) || char.avatar.checkItem(115) || char.avatar.checkEvent("gotMerlin")) && char.avatar.checkEvent("openedDungeonGrate"))
   {
      char1._x = char1.maxLeft = char1.maxRight = char1.targetX = 1004;
      char1._y = char1.ground = 680;
      char1.Static = true;
      char1._xscale = 100;
      char1.interaction = "phrase";
      if(char._x < 1200)
      {
         _root.manualSay(char1, char1.talkyText);
      }
      brick.onRollOver = _root.useArrow;
      brick.onRelease = function()
      {
         char.targetPlayer = char1;
         _root.manualSay(char, "These guys won't let\nme back down there.");
      };
   }
   else
   {
      loader2.unloadClip(char2);
      loader3.unloadClip(char3);
   }
}
function openFloor()
{
   brick._visible = false;
   exit._visible = true;
   for(i = 1; i <= 4; i++)
   {
      t = this["t" + i];
      t.tY = t._y + i * 9;
      t.onEnterFrame = function()
      {
         if(this._y < this.tY)
         {
            this._y += 1;
            this.shade._alpha += 1;
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16773299, 6710886, "squint", 14, "wrinkles", 1, "astroMonk", "astroMonk", "astroMonk", 1, "oldBook", 1, "astroMonk");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", "astroGuard1", 1, "astroGuard1", 1, "astroGuard1", "astroGuard1", 1, "axe", "astroGuard1", "astroGuard1");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 6710886, "squint", "skiMask", 1, "astroGuard1", 1, "astroGuard1", "astroGuard1", 1, "axe", "astroGuard1", "astroGuard1");
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 680;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1790;
upLimit = 0;
downLimit = 740;
roomName = "Castle Library";
roomNo = 168;
hasItems = false;
exit._visible = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 3;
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
