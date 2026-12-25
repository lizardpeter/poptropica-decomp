function adPrep()
{
}
function init()
{
   _root.checkNPCFriend(char7);
   if(char.avatar.checkEvent("beatSpy"))
   {
      char1.talkyText = "Well done. But remember,\na spy's work is never done.";
   }
   else if(char.avatar.checkEvent("startedSpy"))
   {
      char1.talkyText = "Good luck completing\nyour mission.";
   }
   if(char.avatar.checkEvent("passedSpyglass"))
   {
      doorSign.nextFrame();
      doorBlock._visible = false;
   }
   else
   {
      doorBlock.onRollOver = _root.useArrow;
      doorBlock.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      doorBlock.targetFunction = function()
      {
         _root.manualSay(char, "It's locked.");
      };
   }
   char2.action("duck");
   if(!char.avatar.checkItem(64))
   {
      char2.talkyText = "Come see me after\nyou talk to Director D.";
      char2.sayFunction = function()
      {
         char2.action("duck");
      };
   }
   else if(char.avatar.checkEvent("gotClue2"))
   {
      char2.talkyText = "Do you ever get\nthe feeling that\nyou're being watched?";
      char2.sayFunction = function()
      {
         char2.action("duck");
      };
   }
   else
   {
      char2.sayFunction = function()
      {
         char2.sayFunction = function()
         {
            char2.action("duck");
         };
         char.avatar.completeEvent("gotClue2");
         _root.clueNum = 2;
         _root.popup("spydecoder.swf");
         char2.talkyText = "Do you ever get\nthe feeling that\nyou're being watched?";
      };
   }
   createEmptyMovieClip("glanceCheck", getNextHighestDepth());
   glanceCheck.onEnterFrame = function()
   {
      if(Math.random() * 60 < 1)
      {
         char2.avatar.head.eyes.pupils.gotoAndPlay("glance1");
         char2.avatar.head.eyes.gotoAndStop("squint");
      }
   };
}
function init2()
{
   if(!char.avatar.checkEvent("beatSpy"))
   {
      createEmptyMovieClip("laserCheck", getNextHighestDepth());
      laserCheck.onEnterFrame = function()
      {
         if(Math.random() * 90 < 1 && Math.abs(char._x - char3._x) < 300 && Math.abs(char._y - char3._y) < 100 && !char3.engaged)
         {
            this.onEnterFrame = function()
            {
               if(!char3.engaged && Math.random() * 60 < 1 && char3.charState == "stand")
               {
                  char3.action("grief");
               }
            };
            laser.startLaser(char3);
            char3.action("grief");
            char3.targetX = char3.maxLeft = char3.maxRight = char3._x;
            char3.avatar.hair._visible = false;
            char3.avatar.mouthFrame = "distressedMom";
            char3.talkyText = "Aaah! What happened\nto my hair?!";
         }
      };
      delete char5.onEnterFrame;
      loader5.unloadClip(char5);
      delete char6.onEnterFrame;
      loader6.unloadClip(char6);
   }
   else
   {
      if(char5.avatar.gender == 0)
      {
         char5.avatar.hairFrame = 32;
      }
      else
      {
         char5.avatar.hairFrame = 1;
      }
      if(char6.avatar.gender == 0)
      {
         char6.avatar.hairFrame = 32;
      }
      else
      {
         char6.avatar.hairFrame = 1;
      }
      char5.avatar.setParts();
      char6.avatar.setParts();
      char5.avatar.hair._xscale = char5.avatar.hair._yscale = 130;
      char6.avatar.hair._xscale = char6.avatar.hair._yscale = 130;
   }
}
function spray()
{
   for(i = 1; i <= 3; i++)
   {
      dot = Dot.duplicateMovieClip("dot" + getNextHighestDepth(), getNextHighestDepth());
      dot._x = fp1._x + 30 + Math.random() * 10;
      dot._y = fp1._y + 25 + Math.random() * 6;
      dot._alpha = Math.random() * 30 + 10;
      dot._rotation = Math.random() * 360;
      dot.velX = 20 + Math.random() * 10;
      dot.velY = Math.random() * 6 - 3;
      dot._xscale = dot._yscale = Math.random() * 150 + 50;
      dot.onEnterFrame = function()
      {
         this.velX *= 0.9;
         this._x += this.velX;
         this._y += this.velY;
         this._alpha -= 1;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 0, null, 16769649, 15383296, "squint", 10, 1, 1, "agentGirl", "agent1", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 5987163, 5987163, "squint", 2, 1, 1, "agentGuy", "agent2", 1, 1, 1, 1, "agentBelt");
   char2.avatar.nextFrame();
   char3.createNPC(400, 400, 0, 0, "random", undefined, "both");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "random", undefined, "both");
   char4.avatar.nextFrame();
   char4._xscale *= -1;
   char5.createNPC(400, 400, 0, 0, "random", undefined, "both");
   char5.avatar.nextFrame();
   char6.createNPC(400, 400, 0, 0, "random", undefined, "both");
   char6.avatar.nextFrame();
   _root.blankNPC(char7);
   char8.createNPC(300, 300, 0, 0, "specific", 1, null, 1650242, 1650242, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char8.avatar.nextFrame();
   char8._xscale = char8._yscale = char8.charScale = 80;
   _root.nextFrame();
}
baseGround = 2400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5000;
upLimit = 0;
downLimit = 2400;
roomName = "Main Street";
roomNo = 14;
hasItems = false;
var translateMatrix = new flash.geom.Matrix();
var bgBitmap = new flash.display.BitmapData(2800, downLimit, false, 4294967295.0);
var bgBitmap2 = new flash.display.BitmapData(rightLimit - 2800, downLimit, false, 4294967295.0);
var half1 = bg.createEmptyMovieClip("half1", bg.getNextHighestDepth());
var half2 = bg.createEmptyMovieClip("half2", bg.getNextHighestDepth());
bg.half1.attachBitmap(bgBitmap, bg.half1.getNextHighestDepth());
bg.half2.attachBitmap(bgBitmap2, bg.half2.getNextHighestDepth());
translateMatrix.translate(-2800, 0);
bgBitmap.draw(bgVector);
bgBitmap2.draw(bgVector, translateMatrix);
bgVector._visible = false;
bg.half2._x = 2799;
var Chars = new Array();
numChars = 7;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
var loader8 = new MovieClipLoader();
loader8.loadClip("creature.swf", char8);
Chars.push(char8);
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
