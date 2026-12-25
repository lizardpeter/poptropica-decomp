function init()
{
}
function init2()
{
   if(char.avatar.checkEvent("beatIceBoss"))
   {
      loader1.unloadClip(char1);
   }
   else
   {
      char1.chatFunction3 = function()
      {
         _root.takeClick._visible = true;
         char1.chatFunction3 = null;
         if(!char.avatar.checkItem(127))
         {
            _root.pickedItem = 127;
            char.avatar.getItem(127);
            _root.popup("getcard.swf");
            getFunction = function()
            {
               _root.popup("astro_iceboss.swf");
            };
         }
         else
         {
            _root.popup("astro_iceboss.swf");
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16770993,15893790,"open",1,1,"blueKnight","bald","blueKnight","blueKnight","blueKnight",1,1,"blueKnight");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2100;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2072;
upLimit = 0;
downLimit = 1986;
roomName = "Ice Planet 2";
roomNo = 179;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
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
