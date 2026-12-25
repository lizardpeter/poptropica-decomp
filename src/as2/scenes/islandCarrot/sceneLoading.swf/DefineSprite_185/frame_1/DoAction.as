function init()
{
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      btnPrinter._visible = false;
   }
   else if(char.avatar.checkEvent("freedDrone1"))
   {
      char1.avatar.facialFrame = "rabbitCon2";
      char1.avatar.setParts();
      char1.interaction = "phrase";
      char1.talkyText = "Thanks again! Now watch out.\nIf you’re seen without rabbot\nears you’ll be captured!";
      if(!char.avatar.checkItem(44))
      {
         printout.play();
      }
      btnPrinter._visible = false;
   }
   else
   {
      char1.avatar.mouthFrame = "rabbitCon";
      char1.avatar.facialFrame = "rabbitCon";
      char1.avatar.setParts();
      char1.chatFunction3 = function()
      {
         char1._xscale *= -1;
         char1.sayFunction = function()
         {
            char1.sayFunction = null;
            _root.droneNum = 1;
            droneFunction = freeDrone1;
            _root.popup("rabbotears.swf", true);
         };
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, null, 16769649, 0, "open", 9, 1, 1, 29, 19, 14, 1, 1);
   char1.avatar.nextFrame();
   char1.noBlink = true;
   _root.nextFrame();
}
baseGround = 1630;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2273;
upLimit = 0;
downLimit = 1711;
roomName = "Factory Loading Room";
roomNo = 76;
hasItems = false;
freeDrone1 = function()
{
   char1.avatar.mouthFrame = 9;
   char1.avatar.facialFrame = "rabbitCon2";
   char1.avatar.setParts();
   _root.hideSay(char1);
   char1.interaction = "phrase";
   if(char._x > char1._x)
   {
      char1._xscale = -char1.charScale;
   }
   else
   {
      char1._xscale = char1.charScale;
   }
   _root.showSay(char1, "Thank you for freeing me!\nFollow me, there’s something\nyou should see.");
   char1.sayFunction = function()
   {
      if(char._x > btnPrinter._x)
      {
         char.clickTarget(712, 1630);
      }
      else
      {
         char.clickTarget(480, 1630);
      }
      char1.isChar = true;
      char1.clickClipTarget(printerTarget);
      printerTarget.targetFunction = function()
      {
         char1._xscale = char1.charScale;
         char1.isChar = false;
         printout.play();
         _root.takeClick._visible = false;
         char1.interaction = "phrase";
         char1.talkyText = "Thanks again! Now watch out.\nIf you’re seen without rabbot\nears you’ll be captured!";
         btnPrinter._visible = false;
      };
      char1.sayFunction = null;
   };
};
btnPrinter.onRollOver = _root.useArrow;
btnPrinter.onRelease = function()
{
   char.interaction = "statement";
   _root.hideSay(char1);
   char.engaged = false;
   char1.targetHor = true;
   char1.targetVer = true;
   char1.tracking = true;
   char1.targetPlayer = char;
};
crate1.setMask(mask1);
crate2.setMask(mask2);
crate3.setMask(mask3);
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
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
