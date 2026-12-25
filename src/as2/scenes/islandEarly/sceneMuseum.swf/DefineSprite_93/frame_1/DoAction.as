function showInfo(infoText)
{
   info.fld.htmlText = infoText;
   info.sizeBubbles();
   info._alpha = 0;
   info._visible = true;
}
function init()
{
   char.avatar.updateIslandData("Counter", doInit);
}
function doInit()
{
   if(char.avatar.checkItem(PACKAGE_NUM, "Counter") && !char.avatar.checkItem(KEY_NUM, "Counter"))
   {
      char4._visible = true;
      char4.interaction = "chat";
      char4.q1 = "Who are you?";
      char4.a1 = "I'm the Curator\nat the Museum\non Counterfeit Island.";
      char4.q2 = "Why did you\ncall me here?";
      char4.a2 = "I'm afraid you've gotten yourself\ncaught up in something much\nbigger than you realize.";
      char4.chatFunction2 = function()
      {
         char4.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char4, "The world's greatest artwork\nis hidden in a secure location,\nbut now it's in danger!");
         };
      };
      char4.q3 = "Can I help?";
      char4.a3 = "Just be safe – someone you trust\nis watching you very closely.";
      char4.askFunction3 = function()
      {
         delete this.askFunction3;
         _root.takeClick._visible = true;
         char4.sayFunction = function()
         {
            _root.manualSay(char4, "And take this key. Be\ncareful with it, we lost\nmuch just to obtain it.");
            char4.sayFunction = function()
            {
               _root.takeClick._visible = false;
               islands = new Array("Counter");
               char.avatar.getItemForIslands(KEY_NUM, islands);
               _root.pickedItem = KEY_NUM;
               _root.popup("getcard.swf");
               delete this.sayFunction;
            };
         };
      };
   }
   else
   {
      char4._visible = false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(50, 50, 0, 0, "specific", 1, null, 16764057, 13421772, "open", "leo", "beardMed1", 1, "leo", "leo", "leo", 1, 3);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 16768981, 14650167, "squint", "van", "beardShort1", 1, 34, "van", "van", 1, 3);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 16768981, 3355443, "casual", "rat", "beardShort3", 1, 35, "rat", 1, 1, 3);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, null, 16709858, 13421772, "squint", "curator", "bangs1", "curator", "curator", "curator", "curator", 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char4._xscale *= -1;
   _root.nextFrame();
}
baseGround = 767;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1200;
upLimit = 0;
downLimit = 800;
common = false;
useMouse = false;
chatRoom = true;
roomName = "The Museum";
roomNo = 9;
hasItems = false;
info._visible = false;
info.onEnterFrame = function()
{
   this._x += (_xmouse - this._x) / 4.5;
   this._y += (_ymouse - this._y) / 4.5;
   if(this._alpha < 100)
   {
      this._alpha += 10;
   }
};
PACKAGE_NUM = 140;
KEY_NUM = 136;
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
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);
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
