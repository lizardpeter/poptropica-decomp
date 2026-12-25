function init()
{
   char.avatar.hideObtainedItems();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 3355443, "open", 14, 1, "edworker1", 44, "edworker1", "bartholdi", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(500, 500, 0, 0, "specific", 1, norm, 16769649, 10971664, "open", "rat", "mustache1", "edworker2", 44, "edworker2", "van", 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 10066329, "squint", "leo", "mustache1", "franklin", 44, "edison", "bartholdi", 1, 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1672;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2800;
upLimit = 0;
downLimit = 1700;
roomName = "Edison Workshop Outside";
roomNo = 43;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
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
