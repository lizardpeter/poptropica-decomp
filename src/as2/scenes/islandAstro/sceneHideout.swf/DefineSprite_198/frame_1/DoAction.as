function init()
{
   if(char.avatar.checkEvent("openedDungeonGrate"))
   {
      grate._visible = false;
      grateMask._visible = false;
   }
   else
   {
      grate.setMask(grateMask);
      grateExit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      grateExit.targetFunction = function()
      {
         _root.manualSay(char, "The way is blocked.");
      };
   }
   if(char.avatar.checkItem(121))
   {
      item121._visible = false;
      item121.id = null;
   }
   if(char.avatar.checkEvent("madeRocket"))
   {
      merlin.removeMovieClip();
   }
   else if(char.avatar.checkEvent("gotMerlin"))
   {
      merlin.follow();
      merlin._x = char._x;
      merlin._y = char._y;
   }
   else if(char.avatar.checkEvent("foundMerlin"))
   {
      merlin.removeMovieClip();
   }
   else
   {
      onEnterFrame = function()
      {
         if(char._x < 1850)
         {
            delete onEnterFrame;
            merlin.damp = 0.6;
            merlin.land(2200, -100);
            char.avatar.completeEvent("foundMerlin");
         }
      };
   }
   if(char.avatar.checkEvent("brokeDirtWall"))
   {
      hideWall();
   }
}
function init2()
{
}
function explodeWall()
{
   dirtCount = 2000;
   for(i = 1; i <= 20; i++)
   {
      dirtCount++;
      dirt = Dirt.duplicateMovieClip("dirt" + dirtCount, dirtCount);
      dirt._x = wall._x + Math.random() * 40 - 20;
      dirt._y = wall._y + Math.random() * 160 - 80;
      dirt._rotation = Math.random() * 360;
      dirt._xscale = dirt._yscale = Math.random() * 50 + 100;
      dirt.vx = -Math.random() * 12 - 6;
      dirt.vy = Math.random() * 8 - 6;
      dirt.onEnterFrame = function()
      {
         this.vy += gravity;
         this._x += this.vx;
         this._y += this.vy;
         if(this._y > downLimit + 10)
         {
            this.removeMovieClip();
         }
      };
   }
   char.avatar.completeEvent("brokeDirtWall");
   hideWall();
   char.currentWallHit = null;
   char.pushLeft = false;
}
function hideWall()
{
   delete wall.onEnterFrame;
   wall._visible = false;
   wallHit.id = null;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "open", 16, "shadow2", 1, "africanGuy2", "africanGuy2", 1, 1, 1, "africanGuy2", 1);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, 1, 1, "africanLady5", "africanLady5", 1, 1, 1, "africanGuy2", 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 470;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2250;
upLimit = 0;
downLimit = 554;
roomName = "Mordred's Hideout";
roomNo = 177;
hasItems = false;
merlinLanded = true;
createEmptyMovieClip("merlin", getNextHighestDepth());
merlin._x = 1810;
merlin._y = 280;
merlin.loadMovie("popups/merlin.swf");
wall.t = 0;
wall.startX = wall._x;
wall.mag = 0.5;
wall.onEnterFrame = function()
{
   if(char.currentWallHit == wallHit && (char.pushLeft || char.pushRight))
   {
      this.t += 2;
      this.mag += 0.01;
      this._x = this.startX + this.mag * Math.sin(this.t);
      if(this.mag > 1.2)
      {
         explodeWall();
      }
   }
   else
   {
      this.mag = 0.5;
   }
};
btnPoster1.talkyText = "It's some sort of\nmechanical mouse.";
btnPoster2.talkyText = "The text says that this\nmechanical owl will fly\nwherever its owner directs.";
btnPoster3.talkyText = "The text says that\nthis hover craft\ncan run on manure!";
for(i = 1; i <= 3; i++)
{
   poster = this["btnPoster" + i];
   poster.onRollOver = _root.useArrow;
   poster.onRelease = function()
   {
      _root.manualSay(char, this.talkyText);
   };
}
_root.makeBackground();
var Chars = new Array();
numChars = 0;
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
