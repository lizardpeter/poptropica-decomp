function init()
{
   if(char.avatar.checkItem(31))
   {
      doorTarget.targetFunction = function()
      {
         delete char1.onEnterFrame;
         loader1.unloadClip(char1);
      };
      char1.q3 = "<FONT COLOR='#015201'>I have the declaration!</FONT>";
      char1.a3 = "Thank you! You've saved\nthe future of this nation!";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.deleteItem(31);
            char.avatar.completeEvent("returnedDeclaration");
            _root.pickedItem = 31;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char1.avatar.itemFrame = "scroll";
               char1.avatar.setParts();
               char1.Static = true;
               char1.checkHits = true;
               char1.isChar = true;
               char1.clickClipTarget(doorTarget);
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.sayFunction = null;
            delete char1.onRollOver;
            delete char1.onPress;
            char2.talkyText = "It's a good thing\nyou came along!";
         };
         char1.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedDeclaration"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      char2.talkyText = "It's a good thing\nyou came along!";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 10053120, "open", 14, 1, 1, "jefferson", "jefferson", "jefferson", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(200, 400, 0, 0, "specific", 1, norm, 16769649, 10053120, "squint", 17, 1, 1, "adams", "adams", "adams", 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 918;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1762;
upLimit = 0;
downLimit = 931;
roomName = "Graff House Inside";
roomNo = 53;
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
