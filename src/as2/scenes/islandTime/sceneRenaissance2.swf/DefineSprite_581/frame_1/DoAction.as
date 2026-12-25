function init()
{
   if(char.avatar.checkItem(20))
   {
      char1.q3 = "<FONT COLOR='#015201'>I found your notebook!</FONT>";
      char1.a3 = "Thank you! As a reward\nyou may take this prototype\nof my latest invention.";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.deleteItem(20);
            char.avatar.completeEvent("returnedNotebook");
            _root.pickedItem = 20;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char.avatar.getItem(34);
               _root.pickedItem = 34;
               _root.popup("getcard.swf");
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.interaction = "chat";
            char1.a2 = "I'm an artist\nand an inventor.";
            char1.q3 = "Is there anything\nelse you need?";
            char1.a3 = "This notebook is all\nI needed. Thank you!";
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedNotebook"))
   {
      char1.interaction = "chat";
      char1.a2 = "I'm an artist\nand an inventor.";
      char1.q3 = "Is there anything\nelse you need?";
      char1.a3 = "This notebook is all\nI needed. Thank you!";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16771210, 13421772, "open", "leo", "beardMed1", 1, "leo", "leo", "leo", 1, "brush");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, norm, 16771210, 3355443, "open", 1, 1, 1, "leoassist", "leoassist", "leoassist", 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1106;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1914;
upLimit = 0;
downLimit = 1130;
roomName = "Da Vinci Workshop Inside";
roomNo = 63;
hasItems = false;
btnMona.onRollOver = _root.useArrow;
btnMona.onPress = function()
{
   _root.hideSay(char.targetPlayer);
   _root.hideSay(char);
   _root.responding = true;
   _root.showSay(char, "Wow, it's the Mona Lisa!");
};
btnHeli.onRollOver = _root.useArrow;
btnHeli.onPress = function()
{
   _root.hideSay(char.targetPlayer);
   _root.hideSay(char);
   _root.responding = true;
   _root.showSay(char, "It sort of looks\nlike a helicopter.");
};
btnGlider.onRollOver = _root.useArrow;
btnGlider.onPress = function()
{
   _root.hideSay(char.targetPlayer);
   _root.hideSay(char);
   _root.responding = true;
   _root.showSay(char, "These sketches show\na man wearing wings!");
};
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
