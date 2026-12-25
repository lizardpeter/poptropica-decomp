function init()
{
   bottomExit.onEnterFrame = function()
   {
      this.desc[1] = char._x;
   };
   createEmptyMovieClip("fightCheck", getNextHighestDepth());
   fightCheck.onEnterFrame = function()
   {
      for(i = 1; i <= 1; i++)
      {
         curChar = this._parent["char" + i];
         curChar.sideX = curChar._x - char._x;
         curChar.delX = Math.abs(char._x - curChar._x);
         curChar.delY = char._y - curChar.startY;
         if((curChar.sideX < 0 && curChar._xscale < 0 || curChar.sideX > 0 && curChar._xscale > 0 || curChar.delX < 150) && char._x > curChar.leftLimit && char._x < curChar.rightLimit && curChar.delY > -200 && curChar.delY < 10 && (Math.abs(char.speed) > 4 || char.avatar.facialFrame != "chameleon"))
         {
            if(char.hurting && char.jumping)
            {
               curChar.targetX = curChar._x;
            }
            else
            {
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
            curChar.wait = 0;
            curChar.maxSpeed = curChar.runMaxSpeed;
            curChar.id = "hit";
            curChar.avatar.head.mouth.gotoAndStop("angry");
         }
         else
         {
            curChar.maxSpeed = curChar.walkMaxSpeed;
            curChar.id = null;
            curChar.avatar.head.mouth.gotoAndStop(curChar.avatar.mouthFrame);
            curChar.wait++;
            if(curChar.wait > 330)
            {
               curChar.wait = 30;
            }
            else if(curChar.wait > 180)
            {
               curChar.targetX = curChar.targetLeft;
            }
            else if(curChar.wait > 30)
            {
               curChar.targetX = curChar.targetRight;
            }
            else
            {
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
   char2.action("duck");
   char2.sayFunction = function()
   {
      char2.action("duck");
   };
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
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 5586989, "squint", "skiMask", 1, "skiMask", "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent2");
   char1.avatar.nextFrame();
   char1.avatar.meanEyes();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 5987163, 5987163, "squint", 2, 1, 1, "agentGuy", "agent2", 1, 1, 1, 1, "agentBelt");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   _root.nextFrame();
}
baseGround = 3000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4990;
upLimit = 0;
downLimit = 2786;
roomName = "Spy Towers 2";
roomNo = 67;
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
