function init()
{
   if(char.avatar.checkEvent("returnedSunstone") && char.avatar.checkEvent("returnedVase") && char.avatar.checkEvent("returnedNotebook") && char.avatar.checkEvent("returnedDeclaration") && char.avatar.checkEvent("returnedPhonograph") && char.avatar.checkEvent("returnedGoggles") && char.avatar.checkEvent("returnedSalt") && char.avatar.checkEvent("returnedMedal") && char.avatar.checkEvent("returnedBowl") && char.avatar.checkEvent("returnedStatuette") && char.avatar.checkEvent("returnedAmulet"))
   {
      completed = true;
      redLight._visible = false;
      char2.talkyText = "It looks like things have\ncalmed down at Pendulum's Lab.";
   }
   if(char.avatar.checkItem(35) || char.avatar.checkItem(33))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
   }
   else
   {
      doorTarget.targetFunction = function()
      {
         delete char1.onEnterFrame;
         loader1.unloadClip(char1);
      };
      char1.sayFunction = function()
      {
         char1.sayFunction = function()
         {
            char1.Static = true;
            char1.checkHits = true;
            char1.isChar = true;
            char1.clickClipTarget(doorTarget);
            char1.sayFunction = null;
            delete char1.onRollOver;
            delete char1.onPress;
            _root.takeClick._visible = false;
            char1.sayFunction = null;
         };
         _root.showSay(char1, "Please come inside!");
      };
      createEmptyMovieClip("checkPos", this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x > char1._x && char._y > char1._y - 400)
         {
            _root.takeClick._visible = true;
            delete this.onEnterFrame;
            char1.onPress();
         }
      };
      createEmptyMovieClip("griefCheck", getNextHighestDepth());
      griefCheck.onEnterFrame = function()
      {
         if(Math.random() * 31 * 2 < 1 && !char1.engaged && !completed)
         {
            if(Math.random() < 0.5)
            {
               char1.action("grief");
            }
            else
            {
               char1.action("cry");
            }
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, norm, 16769649, 13787697, "open", 10, 1, 4, 42, "rat", "bartholdi", 1, 1, "apron");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "random", undefined, "both");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 3000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5600;
upLimit = 0;
downLimit = 2780;
roomName = "Main Street";
roomNo = 61;
hasItems = false;
btnNews.onRollOver = _root.useArrow;
btnNews.onPress = function()
{
   _root.popup("timenews.swf", true);
};
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 2;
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
