function init()
{
   doorExit._visible = false;
   numGuys = 4;
   createEmptyMovieClip("fightCheck", getNextHighestDepth());
   fightCheck.onEnterFrame = function()
   {
      for(i = 1; i <= numGuys; i++)
      {
         curChar = this._parent["char" + i];
         curChar.sideX = curChar._x - char._x;
         curChar.delX = Math.abs(char._x - curChar._x);
         curChar.delY = char._y - curChar.startY;
         if((curChar.sideX < 0 && curChar._xscale < 0 || curChar.sideX > 0 && curChar._xscale > 0 || curChar.delX < 150) && char._x > curChar.leftLimit && char._x < curChar.rightLimit && curChar.delY > -200 && curChar.delY < 10 && (Math.abs(char.speed) > 2 || char.avatar.facialFrame != "chameleon"))
         {
            if(char.avatar.facialFrame == "chameleon" && curChar.delX > 280)
            {
               curChar.targetX = curChar._x;
            }
            else if(char.hurting && char.jumping)
            {
               if(i == 4)
               {
                  curChar.avatar.head.mouth.gotoAndStop("angry");
               }
               else
               {
                  curChar.avatar.head.mouth.gotoAndStop("dogBite");
               }
               curChar.targetX = curChar._x;
            }
            else
            {
               if(i == 4)
               {
                  curChar.avatar.head.mouth.gotoAndStop("angry");
               }
               else
               {
                  curChar.avatar.head.mouth.gotoAndStop("dogBite");
               }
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
   if(char.avatar.checkEvent("gotClue5"))
   {
      delete char5.onEnterFrame;
      loader5.unloadClip(char5);
      doorExit._visible = true;
      doorBlock._visible = false;
      doorLock._visible = false;
   }
   else
   {
      char5.targetFunction = function()
      {
         char.clickClipTarget(agentHit);
         _root.takeClick._visible = true;
         char5.targetFunction = null;
      };
      agentHit.targetFunction = function()
      {
         char.speed = 0;
         char.action("place");
         createEmptyMovieClip("saveAgent", getNextHighestDepth());
         saveAgent.wait = 0;
         saveAgent.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               char.tracking = true;
               useTargetControl = true;
               char.targetPlayer = char5;
               char5.targeted = true;
               char5.engaged = false;
               char5.interaction = "phrase";
               char5.sayFunction = function()
               {
                  _root.showSay(char5, "I have something that\nwill help you\non your mission.");
                  char5.sayFunction = function()
                  {
                     char.avatar.getItem(62);
                     _root.pickedItem = 62;
                     _root.popup("getcard.swf");
                     getFunction = function()
                     {
                        _root.showSay(char5, "I also have important\ninformation about B.A.D.");
                        char5.sayFunction = function()
                        {
                           char.avatar.completeEvent("gotClue5");
                           char.avatar.getItem(68);
                           _root.pickedItem = 68;
                           _root.popup("getcard.swf");
                           char5.sayFunction = null;
                           getFunction = function()
                           {
                              _root.showSay(char5, "I'll take care of\nthe door guard!");
                              char5.sayFunction = function()
                              {
                                 char5.checkHits = true;
                                 char5.isChar = true;
                                 char5.clickClipTarget(agentExit);
                                 agentExit.targetFunction = function()
                                 {
                                    char5._visible = false;
                                    delete char5.onEnterFrame;
                                    loader5.unloadClip(char5);
                                    _root.takeClick._visible = false;
                                    doorExit._visible = true;
                                    doorBlock._visible = false;
                                    doorLock._visible = false;
                                    numGuys = 3;
                                    char4.speed = 0;
                                    char4.targetX = char4._x;
                                    char4.targetY = char4._y;
                                    char4.action("dizzy");
                                 };
                              };
                           };
                        };
                     };
                  };
               };
            }
            else if(this.wait > 15)
            {
               char5._rotation += -char5._rotation / 4;
               char5._x = char5.targetX += (470 - char5._x) / 4;
            }
            else if(this.wait == 15)
            {
               ropeExplode(char5);
               char5.avatar.arm1._visible = char5.avatar.arm2._visible = char5.avatar.hand1._visible = char5.avatar.hand2._visible = true;
               char5.avatar.facialFrame = char5.avatar.overshirtFrame = 1;
               char5.avatar.setParts();
               char5.action("celebrate");
            }
         };
         agentHit.targetFunction = null;
         agentHit._visible = false;
      };
   }
}
function init2()
{
}
function ropeExplode(clip)
{
   for(i = 1; i <= 8; i++)
   {
      rope = Rope.duplicateMovieClip("rope" + i, getNextHighestDepth());
      rope._x = clip._x + 30;
      rope._y = clip._y - 25;
      rope._rotation = Math.random() * 360;
      rope._xscale = Math.random() * 50 + 50;
      rope.velX = Math.random() * 20 - 10;
      rope.velY = -Math.random() * 20;
      rope.onEnterFrame = function()
      {
         this.velY += 1;
         this._x += this.velX;
         this._y += this.velY;
         if(this._xscale > 5)
         {
            this._xscale -= 5;
         }
         else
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
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 7830663, 7830663, "squint", "dog", 1, "dog", "dog", "bare", "bare", "dog", 1, "dog", 1);
   char1.avatar.nextFrame();
   char1.avatar.meanEyes();
   char1._xscale = char1._yscale = char1.charScale = 100;
   char1.interaction = "none";
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 8413986, 8413986, "squint", "dog", 1, "dog", "dog", "bare", "bare", "dog", 1, "dog", 1);
   char2.avatar.nextFrame();
   char2.avatar.meanEyes();
   char2._xscale = char2._yscale = char2.charScale = 110;
   char2.interaction = "none";
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 2434341, 2434341, "squint", "dog", 1, "dog", "dog", "bare", "bare", "dog", 1, "dog", 1);
   char3.avatar.nextFrame();
   char3.avatar.meanEyes();
   char3._xscale = char3._yscale = char3.charScale = 120;
   char3.interaction = "none";
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 5586989, "squint", "skiMask", 1, "skiMask", "bald", "badAgent", "badAgent", 1, 1, 1, "badAgent2");
   char4.avatar.nextFrame();
   char4.avatar.meanEyes();
   char4.interaction = "none";
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 7422498, 7422498, "squint", 15, 1, "tied", "agentGuy", "agent2", 1, 1, 1, "tied", "agentBelt");
   char5.avatar.nextFrame();
   char5.avatar.arm1._visible = char5.avatar.arm2._visible = char5.avatar.hand1._visible = char5.avatar.hand2._visible = false;
   char5._rotation = 90;
   char5.interaction = "none";
   _root.nextFrame();
}
baseGround = 1872;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2700;
upLimit = 0;
downLimit = 1942;
roomName = "The Docks Interior";
roomNo = 19;
hasItems = false;
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var Chars = new Array();
numCreatures = 3;
numChars = 2;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numCreatures; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("creature.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
for(i = numCreatures + 1; i <= numChars + numCreatures; i++)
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
