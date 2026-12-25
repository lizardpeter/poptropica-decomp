function init()
{
   if(char.avatar.checkItem(92))
   {
      guy.q3 = "<FONT COLOR=\'#015201\'>I\'ll swap you this\nold picture for\nthat scuba gear.</FONT>";
      guy.a3 = "Ah! That\'s just the sort\nof photo I had in mind!\nYou\'ve got yourself a deal!";
      guy.chatFunction3 = function()
      {
         guy.sayFunction = function()
         {
            char.avatar.deleteItem(92);
            _root.pickedItem = 92;
            _root.giveTarget = guy;
            _root.popup("givecard.swf");
            guy.giveFunction = function()
            {
               char.avatar.getItem(91);
               _root.pickedItem = 91;
               _root.popup("getcard.swf");
               guy.sayFunction = null;
               guy.interaction = "phrase";
               guy.talkyText = "A pleasure doing business\nwith you, my friend!";
               scubaGear._visible = false;
            };
         };
      };
   }
   else if(char.avatar.checkItem(91))
   {
      guy.interaction = "phrase";
      guy.talkyText = "A pleasure doing business\nwith you, my friend!";
      scubaGear._visible = false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   guy.createNPC(0,0,0,0);
   guy.avatar.nextFrame();
   guy._xscale *= -1;
   _root.nextFrame();
}
baseGround = 420;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1340;
upLimit = 0;
downLimit = 480;
roomName = "Say Cheese";
roomNo = 141;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
numChars = 0;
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
