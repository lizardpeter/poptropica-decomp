function init()
{
   if(char.avatar.overpantsFrame != "grass")
   {
      char1.interaction = "phrase";
      char1.talkyText = "I only talk to native\nislanders, and you don\'t\nlook like one to me!";
   }
   else if(char.avatar.checkItem(10) && char.avatar.checkItem(12) && char.avatar.checkItem(15))
   {
      char1.interaction = "phrase";
      char1.talkyText = "I see you’ve brought everything.\nI\'ll put the potion into\na coconut for you.";
      char1.sayFunction = function()
      {
         _root.pickedItem = 10;
         _root.giveTarget = char1;
         _root.popup("givecard.swf");
         char1.giveFunction = function()
         {
            _root.pickedItem = 12;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               _root.pickedItem = 15;
               _root.giveTarget = char1;
               _root.popup("givecard.swf");
               char1.giveFunction = function()
               {
                  makePotion.gotoAndPlay(2);
               };
            };
         };
         char1.sayFunction = null;
      };
   }
   else if(char.avatar.checkEvent("madePotion"))
   {
      char1.interaction = "phrase";
      char1.talkyText = "There’s nothing else I can\ndo for you. Good luck!";
   }
   else
   {
      char1.interaction = "chat";
      char1.q1 = "What do you do?";
      char1.q2 = "What do you know\nabout the Great Booga?";
      char1.q3 = "What else can\nyou tell me?";
      char1.a1 = "I mix potions and\nput them in coconuts.";
      char1.a2 = "I can make a potion to calm\nhim, but the key ingredient is\nlocked deep in the ancient ruins.";
      char1.a3 = "Deep in the temple there is a\nwall carving. It will show you\nwhat you need to bring me.";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,norm,16705078,15169814,"open",1,1,"voodoo","voodoo","bare",13,1,"voodoo","voodoo","grass");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1700;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1220;
upLimit = 0;
downLimit = 1380;
roomName = "The Medicine Man";
roomNo = 24;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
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
