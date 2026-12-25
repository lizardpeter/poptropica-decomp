function init()
{
   planeHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "FLY";
   };
   planeHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   planeHit.targetFunction = function()
   {
      _root.popup("nabootimap.swf", false);
   };
   if(char.avatar.checkItem(86) || char.avatar.checkEvent("movedTortoise"))
   {
      item86._visible = false;
      item86.id = null;
   }
   if(char.avatar.checkEvent("wonMancala"))
   {
      char2.talkyText = "Let's play again,\njust for fun.";
   }
   else
   {
      caveExit._visible = false;
      char2.targetFunction = function()
      {
         _root.takeClick._visible = false;
      };
      createEmptyMovieClip("checkPos", this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x > char2._x && char._y < char2._y + 10)
         {
            _root.takeClick._visible = true;
            _root.hideMenu();
            _root.hideChat();
            _root.responding = false;
            _root.hideSay(char.targetPlayer);
            _root.hideSay(char);
            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            useTargetControl = true;
            char.targetPlayer = char2;
            char2.targeted = true;
         }
      };
   }
   char2.sayFunction = function()
   {
      if(winning)
      {
         winning = false;
      }
      else
      {
         _root.popup("mancala.swf", true);
      }
   };
   char3.targetFunction = function()
   {
      if(char.avatar.checkItem(86) || char.avatar.checkEvent("movedTortoise"))
      {
         char3.talkyText = "That was an amazing\nleap! I hope you find\na use for that fig.";
      }
   };
}
function winGame()
{
   delete checkPos.onEnterFrame;
   char2.talkyText = "Let's play again,\njust for fun.";
   _root.manualSay(char2, "Well done!\nYou may pass.");
   winning = true;
   caveExit._visible = true;
   char.avatar.completeEvent("wonMancala");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6373409, 2891798, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 10066329, "squint", "fisherman", "beardMed1", 1, "africanShepherd", "africanShepherd", 1, 1, "shepherdStaff", "africanShepherd", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady2", "africanLady2", "africanLady2", 1, 1, "africanLady2", 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
baseGround = 2800;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3510;
upLimit = 0;
downLimit = 2800;
roomName = "Mountains of the Moon";
roomNo = 118;
hasItems = false;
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
