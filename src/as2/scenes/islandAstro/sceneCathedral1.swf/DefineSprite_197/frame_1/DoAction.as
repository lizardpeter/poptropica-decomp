function init()
{
   if(char.avatar.checkEvent("openedCathedralGate"))
   {
      btnDoor._visible = false;
      gateImage._visible = true;
      doorExit._visible = true;
   }
   if(char.avatar.checkItem(127))
   {
      char1._visible = false;
      char2.targetFunction = function()
      {
         _root.takeClick._visible = true;
      };
      char2.sayFunction = function()
      {
         _root.manualSay(char2, char2.talkyText2);
         char2.sayFunction = function()
         {
            char2.sayFunction = null;
            _root.pickedItem = 127;
            _root.giveTarget = char2;
            _root.popup("givecard.swf");
            char2.giveFunction = function()
            {
               _root.pickedItem = 128;
               _root.popup("givecard.swf");
               char2.giveFunction = function()
               {
                  _root.pickedItem = 129;
                  _root.popup("givecard.swf");
                  char2.giveFunction = function()
                  {
                     showMordred();
                  };
               };
            };
         };
      };
      btnDoor._visible = false;
      doorExit._visible = false;
   }
   else
   {
      loader1.unloadClip(char1);
      loader2.unloadClip(char2);
   }
   portalExit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   portalExit.targetFunction = function()
   {
      char.turn = 1;
      char.onEnterFrame = function()
      {
         this.turn += 0.5;
         this.avatar._rotation -= this.turn;
         this._y -= 2.5;
         this._xscale = this._yscale -= 2;
         if(this._xscale < 5)
         {
            delete this.onEnterFrame;
            this.exitRoom(portalExit);
         }
      };
   };
}
function init2()
{
}
function showMordred()
{
   char1.action("laugh");
   char2.action("laugh");
   char1._alpha = 0;
   char1._visible = true;
   onEnterFrame = function()
   {
      char2._alpha -= 3;
      char1._alpha += 3;
      if(char1._alpha >= 100)
      {
         delete onEnterFrame;
         char2._visible = false;
         _root.manualSay(char1, char1.talkyText);
         char1.sayFunction = function()
         {
            _root.manualSay(char1, char1.talkyText2);
            char1.sayFunction = function()
            {
               _root.manualSay(char1, char1.talkyText3);
               char1.sayFunction = function()
               {
                  char1.action("laugh");
                  onEnterFrame = function()
                  {
                     char1._alpha -= 5;
                     if(char1._alpha <= 0)
                     {
                        delete onEnterFrame;
                        char1._visible = false;
                        _root.takeClick._visible = false;
                        btnDoor._visible = true;
                        char.avatar.deleteItem(127);
                        char.avatar.deleteItem(128);
                        char.avatar.deleteItem(129);
                     }
                  };
               };
            };
         };
      }
   };
}
function openDoor()
{
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
   btnDoor._visible = false;
   gateImage._visible = true;
   doorExit._visible = true;
   char.avatar.completeEvent("openedCathedralGate");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16768982, 15893790, "squint", 1, "cyberJester", "cyberJester", "cyberJester", "cyberJester", "cyberJester", 1, 1, 1, 1);
   char1.avatar.meanEyes();
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16770993, 9525299, "squint", "astroPrincess", "astroEvilPrincess", 1, "astroEvilPrincess", "astroEvilPrincess", "astroEvilPrincess", 1, 1, 1, "astroEvilPrincess");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2600;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1946;
upLimit = 0;
downLimit = 2800;
roomName = "Cathedral 1";
roomNo = 171;
hasItems = false;
gateImage._visible = false;
btnDoor.onRollOver = _root.useArrow;
btnDoor.onRelease = function()
{
   char.clickClipTarget(this);
};
btnDoor.targetFunction = function()
{
   _root.popup("astro_gate.swf", true);
};
swirl.onEnterFrame = function()
{
   this._rotation += 5;
};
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
