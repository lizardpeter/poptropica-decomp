function init()
{
   if(char.avatar.checkEvent("startedTeleporter"))
   {
      hitComputer._visible = false;
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
   }
   else
   {
      teleporter._visible = false;
      teleporterHit._visible = false;
      char1._visible = false;
      hitComputer.onRollOver = _root.useArrow;
      hitComputer.onRelease = function()
      {
         char.clickClipTarget(targetComputer);
      };
      createEmptyMovieClip("cageCheck", getNextHighestDepth());
      cageCheck.wait = 0;
      targetComputer.targetFunction = function()
      {
         targetComputer.targetFunction = function()
         {
            _root.popup("spycomputer.swf", true);
         };
         _root.takeClick._visible = true;
         cage.play();
         cageCheck.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 20)
            {
               _root.manualSay(char, "Oh no! I set off\nthe security system!");
               this.wait = 0;
               delete this.onEnterFrame;
            }
         };
         char.sayFunction = function()
         {
            char.sayFunction = null;
            char1._visible = true;
            char1.isChar = true;
            char1.clickClipTarget(cageTarget);
            cageTarget.targetFunction = function()
            {
               char1.speed = 0;
               char1.action("place");
               cageCheck.onEnterFrame = function()
               {
                  this.wait++;
                  if(this.wait > 50)
                  {
                     _root.manualSay(char1, "It's a good thing I\nmade it here too!");
                     this.wait = 0;
                     delete this.onEnterFrame;
                  }
                  else if(this.wait == 20)
                  {
                     cage.play();
                  }
               };
               char1.sayFunction = function()
               {
                  _root.manualSay(char1, "Now see if you\ncan get this\nteleporter working.");
                  char1.interaction = "phrase";
                  char1.talkyText = "Now see if you\ncan get this\nteleporter working.";
                  char1.sayFunction = function()
                  {
                     char1.sayFunction = null;
                     _root.takeClick._visible = false;
                  };
               };
            };
         };
      };
   }
}
function init2()
{
}
function startTeleporter()
{
   _root.takeClick._visible = true;
   char.avatar.completeEvent("startedTeleporter");
   hitComputer._visible = false;
   teleporter._visible = true;
   teleporterHit._visible = true;
   _root.manualSay(char1, "It's working at last!\nBwaaah ha ha ha!");
   char1.sayFunction = function()
   {
      char1.clickClipTarget(teleporterTarget);
      teleporterTarget.targetFunction = function()
      {
         char1.avatar.gotoAndPlay("stand");
         char1.onEnterFrame = function()
         {
            if(this._alpha > 0)
            {
               this._alpha -= 20;
            }
            else
            {
               delete char1.onEnterFrame;
               loader1.unloadClip(char1);
               _root.takeClick._visible = false;
            }
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 5987163, "squint", 14, 1, 1, "tailor", "directorD", "SS", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1405;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2260;
upLimit = 0;
downLimit = 1478;
roomName = "Control Center Interior";
roomNo = 38;
hasItems = false;
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var Chars = new Array();
numChars = 1;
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
