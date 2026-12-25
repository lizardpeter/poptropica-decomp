function init()
{
   if(char.avatar.checkItem(1005))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I think I\'ll change my\nname to Hot Dog Boy.";
      char1.avatar.packFrame = "hero7";
      char1.avatar.overpantsFrame = "underwear";
      char1.avatar.itemFrame = "hotdog";
      char1.avatar.setParts();
   }
   else if(char.avatar.checkEvent("beatBosses"))
   {
      char1.avatar.packFrame = "hero7";
      char1.avatar.overpantsFrame = "underwear";
      char1.avatar.setParts();
      char1.q1 = "";
      if(char.avatar.checkItem(54))
      {
         char1.q2 = "Here\'s a hot dog.";
         char1.a2 = "Oh boy! The medallion\nis all yours.";
         char1.chatFunction2 = function()
         {
            char1.sayFunction = function()
            {
               char.avatar.deleteItem(54);
               _root.pickedItem = 54;
               _root.giveTarget = char1;
               _root.popup("givecard.swf");
               char1.giveFunction = function()
               {
                  char.avatar.getItem(1005);
                  _root.pickedItem = 1005;
                  _root.popup("congrats.swf");
                  char1.sayFunction = null;
                  char1.interaction = "phrase";
                  char1.talkyText = "I think I\'ll change my\nname to Hot Dog Boy.";
                  char1.avatar.itemFrame = "hotdog";
                  char1.avatar.item.gotoAndStop("hotdog");
               };
            };
         };
      }
      else
      {
         char1.q2 = "I don\'t have\na hot dog.";
         char1.a2 = "Oh, that\'s a pity.";
      }
      char1.q3 = "I don\'t want to trade.";
      char1.a3 = "Ok, let me know if\nyou change your mind.";
      char1.talkyText = "Have you seen my\nname in the papers?\nI\'m a real hero now!";
      char1.interaction = "phrase";
      char1.targetFunction = function()
      {
         _root.takeClick._visible = true;
         char1.targetFunction = null;
      };
      char1.sayFunction = function()
      {
         _root.showSay(char1,"But I need to look\nafter my comic shop.");
         char1.sayFunction = function()
         {
            _root.showSay(char1,"So I\'d be willing to\ntrade this medallion\nfor a good hot dog!");
            char1.sayFunction = function()
            {
               char1.interaction = "chat";
               _root.showChat(char);
               _root.loadChat(char1);
               char1.sayFunction = null;
               _root.takeClick._visible = false;
            };
         };
      };
   }
   else if(char.avatar.checkItem(52))
   {
      char1.q3 = "Thanks for the handbook.";
      char1.a3 = "I\'ve spent most of\nmy life doing research\nfor that book!";
   }
   else
   {
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char1.q3 = "Thanks for the handbook.";
            char1.a3 = "I\'ve spent most of\nmy life doing research\nfor that book!";
            char.avatar.getItem(52);
            _root.pickedItem = 52;
            _root.popup("getcard.swf");
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
}
function ringBell()
{
   if(rings <= 6)
   {
      if(rings > 5)
      {
         _root.manualSay(char1,"I really need to get\nrid of that thing.");
      }
      else if(rings > 2)
      {
         _root.manualSay(char1,"What do you want!?");
      }
      else if(rings > 0)
      {
         _root.manualSay(char1,"Umm, I\'m right here.");
      }
   }
   rings++;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16046256,15383296,"open","nerd","acne","nerd","nerd","nerd","nerd",1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 452;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1482;
upLimit = 0;
downLimit = 497;
roomName = "The Comic Shop";
roomNo = 98;
hasItems = false;
rings = 0;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf",char1);
Chars.push(char1);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
