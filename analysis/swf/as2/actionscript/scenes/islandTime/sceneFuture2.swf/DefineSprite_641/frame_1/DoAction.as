function init()
{
   if(char.avatar.checkItem(1003))
   {
      char1.interaction = "chat";
      char1.q1 = "Who are you?";
      char1.a1 = "I am you 50 years\nin the future.";
      char1.q2 = "What do you like most\nabout the future?";
      char1.a2 = "We live our lives in a way\nthat doesn\'t harm the earth.";
      char1.q3 = "So the future\nhas been saved?";
      char1.a3 = "You\'ve done your part.\nBut people all around the world\nhave a large part to play too.";
   }
   else
   {
      char1.targetFunction = function()
      {
         char.action("laugh");
         char1.targetFunction = null;
      };
      char1.sayFunction = function()
      {
         char1.sayFunction = function()
         {
            item = 1003;
            char.avatar.getItem(item);
            _root.pickedItem = item;
            _root.popup("congrats.swf");
            char1.interaction = "chat";
            char1.q1 = "Who are you?";
            char1.a1 = "I am you 50 years\nin the future.";
            char1.q2 = "What do you like most\nabout the future?";
            char1.a2 = "We live our lives in a way\nthat doesn\'t harm the earth.";
            char1.q3 = "So the future\nhas been saved?";
            char1.a3 = "You\'ve done your part.\nBut people all around the world\nhave a large part to play too.";
            _root.takeClick._visible = false;
            char1.sayFunction = null;
         };
         _root.showSay(char1,"Take this gold medallion.\nYou\'ve earned it!");
      };
      this.createEmptyMovieClip("checkPos",this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x > 1570 && char._y < 334)
         {
            _root.takeClick._visible = true;
            _root.hideMenu();
            _root.hideChat();
            _root.responding = false;
            _root.hideSay(char.targetPlayer);
            _root.hideSay(char);
            char.targetHor = true;
            char.targetVer = true;
            char.tracking = true;
            char.targetPlayer = char1;
            useTargetControl = true;
            char1.targeted = true;
            delete this.onEnterFrame;
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"random");
   char1.createBackPlayer();
   char1.avatar.hairColor = 15658734;
   char1.avatar.facialFrame = "old";
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 670;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2094;
upLimit = 0;
downLimit = 687;
roomName = "Future Apartment";
roomNo = 51;
hasItems = false;
btnRobot.onRollOver = _root.useArrow;
btnRobot.onPress = function()
{
   _root.hideSay(char.targetPlayer);
   _root.hideSay(char);
   _root.responding = true;
   _root.showSay(char,"Would you please stop\nfollowing me around!");
};
_root.makeBackground();
wallScreen.bg.attachBitmap(bm0_0,wallScreen.bg.getNextHighestDepth());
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
