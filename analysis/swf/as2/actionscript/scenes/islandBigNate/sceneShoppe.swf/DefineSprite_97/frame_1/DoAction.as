function init()
{
   if(char.avatar.checkItem(1008))
   {
      dad.talkyText = "You saved the school!\nIf only you could do the\nsame for Nate\'s report card.";
      nate.removeMovieClip();
   }
   else
   {
      dad.sayFunction = function()
      {
         nate.targetX = nate._x;
         _root.manualSay(nate,"Save the school?? Are\nyou crazy, Dad? Why waste\nthe treasure on THAT?");
      };
   }
   nate.createNPC(500,-300,0,0);
   nate.avatar.nextFrame();
   nate.avatar.mouthFrame = 2;
   nate.interaction = "phrase";
   nate.talkyText = "Looks like Mrs. Godfrey\nhas confiscated all the\nbubble gum again.";
   if(!char.avatar.checkItem(90))
   {
      gumTarget.hitArea = gumHit;
      gumTarget.onRollOver = _root.useArrow;
      gumTarget.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      gumTarget.targetFunction = function()
      {
         _root.manualSay(char,"Empty! Well, maybe there\'s\nsome other place on the\nisland to find gum.");
      };
   }
}
function init2()
{
   nate._x = char._x;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   dad.createNPC(0,0,0,0);
   dad.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 710;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1635;
upLimit = 0;
downLimit = 800;
roomName = "Pop-In Shoppe";
roomNo = 154;
hasItems = false;
attachMovie("Nate","nate",getNextHighestDepth(),{_x:700,_y:baseGround});
btnNewspaper.onRollOver = _root.useArrow;
btnNewspaper.onRelease = function()
{
   _root.popup("bignate_newspaper.swf",true);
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
