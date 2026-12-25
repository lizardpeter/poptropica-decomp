function init()
{
   nate.createNPC(0,0,0,0);
   nate.avatar.nextFrame();
   nate.interaction = "phrase";
   nate.talkyText = "This is a great place\nto hang out! Mrs. Godfrey\ncan\'t climb up here!";
   onEnterFrame = function()
   {
      if(char._x > 580 && char.speed != 0)
      {
         nate.targetX = 780;
      }
      else if(char._x < 550 && char.speed != 0)
      {
         nate.targetX = 400;
      }
   };
}
function winFootball()
{
   if(!char.avatar.checkItem(102))
   {
      _root.takeClick._visible = true;
      _root.manualSay(nate,"Wow, you\'re good!\nHere\'s your prize.\nI made it myself!");
      nate.sayFunction = function()
      {
         nate.sayFunction = null;
         _root.takeClick._visible = false;
         char.avatar.getItem(102);
         _root.pickedItem = 102;
         _root.popup("getcard.swf");
      };
   }
   else
   {
      _root.manualSay(nate,"You\'re good at this!");
   }
}
function loseFootball()
{
   _root.manualSay(nate,"Nice try, but\nyou\'ll need to do\nbetter than that!");
}
function winJail()
{
   if(!char.avatar.checkItem(95))
   {
      _root.takeClick._visible = true;
      _root.manualSay(nate,"You got it! As promised,\nhere\'s your tasty prize.");
      nate.sayFunction = function()
      {
         nate.sayFunction = null;
         _root.takeClick._visible = false;
         char.avatar.getItem(95);
         _root.pickedItem = 95;
         _root.popup("getcard.swf");
      };
   }
   else
   {
      _root.manualSay(nate,"You got it!");
   }
}
function loseJail()
{
   _root.manualSay(nate,"Ha! I stumped you!");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 410;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1130;
upLimit = 0;
downLimit = 480;
roomName = "Playground Hut";
roomNo = 145;
hasItems = false;
attachMovie("Nate","nate",getNextHighestDepth(),{_x:566,_y:baseGround});
footballTarget.hitArea = footballHit;
footballTarget.onRollOver = function()
{
   _root.useArrow();
};
footballTarget.onRelease = function()
{
   char.clickClipTarget(this);
};
footballTarget.targetFunction = function()
{
   _root.takeClick._visible = true;
   nate.targetX = nate._x;
   if(char.avatar.checkItem(102))
   {
      _root.manualSay(nate,"Let\'s play again!");
   }
   else
   {
      _root.manualSay(nate,"If you can score 3 out\nof 5 shots I\'ll give you\nsomething really cool!");
   }
   nate.sayFunction = function()
   {
      nate.sayFunction = null;
      _root.takeClick._visible = false;
      _root.popup("bignate_football.swf",true);
   };
};
jailTarget.hitArea = jailHit;
jailTarget.onRollOver = function()
{
   _root.useArrow();
};
jailTarget.onRelease = function()
{
   char.clickClipTarget(this);
};
jailTarget.targetFunction = function()
{
   _root.takeClick._visible = true;
   nate.targetX = nate._x;
   if(char.avatar.checkItem(95))
   {
      _root.manualSay(nate,"Want to play again?");
   }
   else
   {
      _root.manualSay(nate,"I\'ll think of a word.\nFigure it out and I\'ll\ngive you something tasty!");
   }
   nate.sayFunction = function()
   {
      nate.sayFunction = null;
      _root.takeClick._visible = false;
      _root.popup("bignate_hangman.swf",true);
   };
};
_root.makeBackground();
var Chars = new Array();
numChars = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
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
