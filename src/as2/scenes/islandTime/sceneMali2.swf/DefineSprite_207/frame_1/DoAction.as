function init()
{
   char1.sayFunction = function()
   {
      _root.popup("malidocs.swf", true);
   };
   if(char.avatar.checkEvent("gotDeclaration"))
   {
      char1.talkyText = "You have the document you wanted,\nbut you can piece the painting\ntogether again if you'd like.";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 10844212, 4140829, "squint", "leo", "beardShort1", 1, "turbinGuy", "maliGuy2", 1, 1, "scroll");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, norm, 10844212, 4140829, "open", 5, 3, 1, "turbinGuy", "maliGuy1", 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, norm, 10844212, 4140829, "squint", 18, 1, 1, "turbinLady", "maliLady1", 1, 1, 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 939;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1795;
upLimit = 0;
downLimit = 955;
roomName = "Mali Empire Inside";
roomNo = 59;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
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
