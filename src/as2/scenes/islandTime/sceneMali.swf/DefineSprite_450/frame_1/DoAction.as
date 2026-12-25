function init()
{
   if(char.avatar.checkItem(21))
   {
      char1.q3 = "<FONT COLOR='#015201'>I found your salt rocks!</FONT>";
      char1.a3 = "Thank you! I was afraid\nmy fortune had been lost!";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.deleteItem(21);
            char.avatar.completeEvent("returnedSalt");
            _root.pickedItem = 21;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char1.avatar.itemFrame = "bag";
               char1.avatar.mouthFrame = 5;
               char1.avatar.setParts();
               char1.action("celebrate");
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.interaction = "phrase";
            char1.talkyText = "Thank you! You've saved\nmy family's fortune!";
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedSalt"))
   {
      char1.avatar.itemFrame = "bag";
      char1.avatar.mouthFrame = 5;
      char1.avatar.setParts();
      char1.interaction = "phrase";
      char1.talkyText = "Thank you! You've saved\nmy family's fortune!";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 10844212, 4140829, "open", "van", 1, 1, "turbinGuy", "maliGuy1", 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 0, norm, 10844212, 4140829, "open", 18, 1, 1, "turbinLady", "maliLady1", 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 0, norm, 10844212, 4140829, "squint", 18, 1, 1, "turbinLady", "maliLady2", 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(50, 50, 0, 0, "specific", 1, norm, 10844212, 4140829, "open", "van", 1, 1, "turbinGuy", "maliGuy1", 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(50, 50, 0, 0, "specific", 1, norm, 10844212, 4140829, "open", "van", 1, 1, "turbinGuy", "maliGuy1", 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(50, 50, 0, 0, "specific", 1, norm, 10844212, 4140829, "open", "van", 1, 1, "turbinGuy", "maliGuy1", 1, 1, 1);
   char6.avatar.nextFrame();
   char7.createNPC(50, 50, 0, 0, "specific", 1, norm, 10844212, 4140829, "open", "van", 1, 1, "turbinGuy", "maliGuy1", 1, 1, 1);
   char7.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1776;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3796;
upLimit = 0;
downLimit = 1846;
roomName = "Mali Empire Outside";
roomNo = 58;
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
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);
var loader5 = new MovieClipLoader();
loader5.loadClip("char.swf", char5);
Chars.push(char5);
var loader6 = new MovieClipLoader();
loader6.loadClip("char.swf", char6);
Chars.push(char6);
var loader7 = new MovieClipLoader();
loader7.loadClip("char.swf", char7);
Chars.push(char7);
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
