function init()
{
   if(char.avatar.checkItem(124))
   {
      item124._visible = false;
      item124.id = null;
   }
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, null, 7821111, 2891798, "open", 16, "shadow2", 1, "africanGuy2", "africanGuy2", 1, 1, 1, "africanGuy2", 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady5", "africanLady5", 1, 1, 1, "africanGuy2", 1);
   char3.avatar.nextFrame();
   char4.createNPC(200, 200, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady6", "africanLady6", 1, 1, 1, "africanLady6", 1);
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 470;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1228;
upLimit = 0;
downLimit = 530;
roomName = "Castle Princess Room";
roomNo = 170;
hasItems = false;
btnCharts.onRollOver = _root.useArrow;
btnCharts.onRelease = function()
{
   _root.manualSay(char, "Wow, the princess was\nreally into space!");
};
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 0;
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
