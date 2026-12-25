function init()
{
   planeHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "FLY";
   };
   planeHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   planeHit.targetFunction = function()
   {
      _root.popup("nabootimap.swf", false);
   };
   if(char.avatar.checkItem(81) || char.avatar.checkItem(84))
   {
      item81._visible = false;
      item81.id = null;
   }
   if(char.avatar.checkEvent("passedNileRiddle"))
   {
      hideStuff();
      bush._visible = false;
   }
   else
   {
      caveHit._visible = false;
      char2.chatFunction3 = function()
      {
         char2.sayFunction = function()
         {
            char2.sayFunction = null;
            _root.popup("nabootiriddle.swf", false);
         };
      };
   }
}
function passRiddle()
{
   char.avatar.completeEvent("passedNileRiddle");
   hideStuff();
   bush.onRollOver = _root.useArrow;
   bush.onRelease = function()
   {
      this.onEnterFrame = function()
      {
         this._alpha -= 5;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
         }
      };
   };
}
function hideStuff()
{
   caveHit._visible = true;
   animals._visible = false;
   delete char2.onEnterFrame;
   loader2.unloadClip(char2);
   basket._x = 485;
   basket._y = 341;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6373409, 2891798, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 7821111, 2891798, "open", 18, "africanPaint1", 1, "africanLady1", "africanLady1", "africanLady1", 1, 1, "africanLady1", 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1754;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2744;
upLimit = 0;
downLimit = 1754;
roomName = "Blue Nile 1";
roomNo = 123;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 2;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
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
