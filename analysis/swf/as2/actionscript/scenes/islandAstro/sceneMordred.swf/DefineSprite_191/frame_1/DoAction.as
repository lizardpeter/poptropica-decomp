function init()
{
   if(!char.avatar.checkItem(1009))
   {
      i = 1;
      while(i <= 3)
      {
         this["light" + i]._visible = false;
         i++;
      }
   }
   if(char.avatar.checkEvent("usedMuseumCoin"))
   {
      char1.talkyText = "Feel free to look around.";
   }
   else
   {
      btnBooks._visible = false;
      onEnterFrame = function()
      {
         if(Math.abs(650 - char._x) > 100)
         {
            _root.takeClick._visible = true;
            char1.onPress();
         }
      };
      char1.targetFunction = function()
      {
         _root.takeClick._visible = false;
      };
   }
   if(!char.avatar.checkItem(119))
   {
      char1.targetFunction = function()
      {
         _root.takeClick._visible = true;
      };
      char1.sayFunction = function()
      {
         _root.manualSay(char1,"You can take this\npamphlet, though.");
         char1.sayFunction = function()
         {
            char.avatar.getItem(119);
            _root.pickedItem = 119;
            _root.popup("getcard.swf");
            char1.sayFunction = null;
            char1.targetFunction = function()
            {
               _root.takeClick._visible = false;
            };
            _root.takeClick._visible = false;
         };
      };
   }
   if(char.avatar.checkItem(125))
   {
      btnBooks._visible = false;
   }
   if(char.avatar.checkItem(124))
   {
      btnBed.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      btnBed.targetFunction = function()
      {
         btnBed._visible = false;
         char.action("place");
      };
      placeFunction = function()
      {
         placeFunction = null;
         char.avatar.getItem(122);
         _root.pickedItem = 122;
         _root.popup("getcard.swf");
      };
   }
   if(char.avatar.checkItem(122))
   {
      btnBed._visible = false;
   }
}
function init2()
{
}
function useCoin()
{
   _root.takeClick._visible = true;
   char1.targetFunction = null;
   char1.onPress();
   char1.talkyText = "Thank you. Feel\nfree to look around.";
   char1.sayFunction = function()
   {
      delete onEnterFrame;
      char.avatar.completeEvent("usedMuseumCoin");
      btnBooks._visible = true;
      char.avatar.deleteItem(111);
      _root.pickedItem = 111;
      _root.giveTarget = char1;
      _root.popup("givecard.swf");
      char1.sayFunction = null;
      _root.takeClick._visible = false;
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16770993,15893790,"squint","fisherman","goat8",1,"astroCurrator","astroCurrator","astroCurrator",1,1,1,"astroCurrator");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 680;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1296;
upLimit = 0;
downLimit = 726;
roomName = "House of Mordred";
roomNo = 185;
hasItems = false;
btnBooks.onRollOver = _root.useArrow;
btnBooks.onRelease = function()
{
   _root.takeClick._visible = true;
   char1.onPress();
   char1.prevText = char1.talkyText;
   char1.talkyText = "Sorry, the books must\nstay exactly as they are!\nI guess you can have this\nold library slip, though.";
   char1.sayFunction = function()
   {
      char.avatar.getItem(125);
      _root.pickedItem = 125;
      _root.popup("getcard.swf");
      char1.sayFunction = null;
      char1.talkyText = char1.prevText;
      btnBooks._visible = false;
      _root.takeClick._visible = false;
   };
};
btnBed.onRollOver = _root.useArrow;
btnBed.onRelease = function()
{
   _root.manualSay(char,"I see no reason to fish\naround under the bed.");
};
_root.makeBackground();
var Chars = new Array();
numChars = 1;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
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
