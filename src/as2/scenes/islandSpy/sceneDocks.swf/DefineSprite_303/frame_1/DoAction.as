function init()
{
   createEmptyMovieClip("fightCheck", getNextHighestDepth());
   fightCheck.onEnterFrame = function()
   {
      if(char.avatar.facialFrame == "chameleon")
      {
         doorBlock2._visible = false;
      }
      else
      {
         doorBlock2._visible = true;
      }
      for(i = 1; i <= 4; i++)
      {
         curChar = this._parent["char" + i];
         curChar.sideX = curChar._x - char._x;
         curChar.delX = Math.abs(char._x - curChar._x);
         curChar.delY = char._y - curChar.startY;
         if((curChar.sideX < 0 && curChar._xscale < 0 || curChar.sideX > 0 && curChar._xscale > 0 || curChar.delX < 150) && char._x > curChar.leftLimit && char._x < curChar.rightLimit && curChar.delY > -200 && curChar.delY < 10 && (Math.abs(char.speed) > 2 || char.avatar.facialFrame != "chameleon"))
         {
            if(char.avatar.facialFrame == "chameleon" && curChar.delX > 300)
            {
               curChar.targetX = curChar._x;
            }
            else if(char.hurting && char.jumping)
            {
               curChar.avatar.head.mouth.gotoAndStop("angry");
               curChar.targetX = curChar._x;
            }
            else
            {
               curChar.avatar.head.mouth.gotoAndStop("angry");
               curChar.targetX = char._x;
               if(char._y < curChar._y && curChar.delX < 200)
               {
                  curChar.targetY = char._y - 100;
                  curChar.targetVer = true;
               }
               else
               {
                  curChar.targetY = curChar.startY;
                  curChar.targetVer = false;
               }
            }
            curChar.pauseWait = 0;
            curChar.maxSpeed = curChar.runMaxSpeed;
            curChar.id = "hit";
         }
         else
         {
            curChar.maxSpeed = curChar.walkMaxSpeed;
            curChar.id = null;
            curChar.avatar.head.mouth.gotoAndStop(curChar.avatar.mouthFrame);
            if(curChar.pauseWait > 30)
            {
               curChar.wait++;
               if(curChar.wait > 300)
               {
                  curChar.wait = 0;
               }
               else if(curChar.wait > 150)
               {
                  curChar.targetX = curChar.targetLeft;
               }
               else
               {
                  curChar.targetX = curChar.targetRight;
               }
            }
            else
            {
               curChar.pauseWait++;
               curChar.targetX = curChar._x;
               if(curChar.charState == "stand")
               {
                  curChar.action("think");
               }
            }
            curChar.targetY = curChar.startY;
            curChar.targetVer = false;
         }
      }
   };
   doorBlock.onRollOver = _root.useArrow;
   doorBlock.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   doorBlock.targetFunction = function()
   {
      _root.manualSay(char, "It's locked.");
   };
   doorBlock2.onRollOver = _root.useArrow;
   doorBlock2.onRelease = function()
   {
      _root.manualSay(char, "I'd have to be\ninvisible to get\npast those guards!");
   };
   doorExit._visible = false;
   if(char.avatar.checkEvent("gotClue5"))
   {
      doorExit._visible = true;
      doorBlock._visible = false;
      doorLock._visible = false;
   }
   if(!char.avatar.checkItem(64))
   {
      char5.a3 = "Come see me after\nyou talk to Director D.";
   }
   else if(char.avatar.checkEvent("gotClue3"))
   {
      char5.q3 = "Thanks for the message.";
      char5.a3 = "Good luck!";
   }
   else
   {
      char5.chatFunction3 = function()
      {
         char.avatar.completeEvent("gotClue3");
         _root.clueNum = 3;
         _root.popup("spydecoder.swf");
         char5.q3 = "Thanks for the message.";
         char5.a3 = "Good luck!";
         char5.chatFunction3 = null;
      };
   }
   createEmptyMovieClip("glanceCheck", getNextHighestDepth());
   glanceCheck.onEnterFrame = function()
   {
      if(Math.random() * 60 < 1)
      {
         char5.avatar.head.eyes.pupils.gotoAndPlay("glance1");
      }
   };
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 5586989, "squint", "skiMask", 1, "skiMask", "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent2");
   char1.avatar.nextFrame();
   char1.avatar.meanEyes();
   char1.interaction = "none";
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "squint", "prisoner4", "shadow2", "eyePatch", "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent1");
   char2.avatar.nextFrame();
   char2.avatar.meanEyes();
   char2.interaction = "none";
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 5586989, "squint", 7, 1, "skiMask", "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent2");
   char3.avatar.nextFrame();
   char3.avatar.meanEyes();
   char3.interaction = "none";
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "squint", "prisoner4", "shadow2", "eyePatch", "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent1");
   char4.avatar.nextFrame();
   char4.avatar.meanEyes();
   char4.interaction = "none";
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 8882027, 8882027, "squint", 2, 1, "trash", 26, 1, 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2500;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4988;
upLimit = 0;
downLimit = 2452;
roomName = "The Docks";
roomNo = 18;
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
numChars = 5;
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
