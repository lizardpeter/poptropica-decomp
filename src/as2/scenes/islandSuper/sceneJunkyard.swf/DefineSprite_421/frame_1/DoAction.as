function init()
{
   if(char.avatar.checkEvent("beatBoss5"))
   {
      knobs._visible = false;
      fridge._visible = false;
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      char2.talkyText = "Thanks for your help.\nWe'll secure the area.";
      char3.talkyText = "That was amazing\nwork! Thanks!";
   }
   else
   {
      char1.targetFunction = function()
      {
         stompWait = shakeWait = 93;
      };
      knobs.onRollOver = _root.useArrow;
      knobs.onRelease = function()
      {
         char.clickClipTarget(knobsTarget);
      };
      knobsTarget.targetFunction = function()
      {
         _root.popup("supercrane.swf", true);
      };
      createEmptyMovieClip("shaker", getNextHighesteDepth());
      shakeWait = 62;
      stompWait = 62;
      shaker.onEnterFrame = function()
      {
         if(!pausedGame && char1.coordinates.y - _root._y > 0 && char1.coordinates.y - _root._y < 800 && char._x > 400)
         {
            stompWait++;
            if(stompWait > 93)
            {
               stompWait = 0;
               char1.action("stomp");
               _root.showSound("gr", char1._x, char1._y - 120);
            }
            shakeWait++;
            if(shakeWait > 107)
            {
               shakeWait = 14;
               shakeScene();
               _root.showSound("boom", char1._x, char1._y + 30, 4);
               if(!char.jumping)
               {
                  _root.showSound("boom", char._x, char._y, 4);
                  char.hurting = true;
                  char.ground = baseGround;
                  char.jumping = true;
                  char.charState = "jump";
                  char.avatar.gotoAndPlay("hurt");
                  char.spin = -12;
                  char.vSpeed = -10;
                  if(char._x < char1._x)
                  {
                     char.speed = -10;
                  }
                  else
                  {
                     char.speed = 10;
                  }
               }
            }
            if(char._x < char1._x)
            {
               char1._xscale = char1.charScale;
            }
            else
            {
               char1._xscale = -char1.charScale;
            }
         }
      };
   }
}
function init2()
{
   if(!char.avatar.checkEvent("beatBoss5"))
   {
      panWait = 0;
      _root.takeClick._visible = true;
      createEmptyMovieClip("checkPan", getNextHighestDepth());
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 108.5)
         {
            _root.takeClick._visible = false;
            delete this.onEnterFrame;
         }
         else if(panWait > 93)
         {
            panChar = char;
         }
         else if(panWait > 62 && !shookBoss)
         {
            shookBoss = true;
            shakeScene();
            _root.showSound("boom", char1._x, char1._y + 30, 4);
         }
         else if(panWait > 46.5 && !posedBoss)
         {
            posedBoss = true;
            char1.action("stomp");
            _root.showSound("gr", char1._x, char1._y - 120);
         }
         else if(panWait > 15)
         {
            panChar = char1;
         }
      };
   }
}
function captureVillain()
{
   _root.popup("supernews.swf", false);
}
function shakeScene()
{
   shake = 10;
   doShake = true;
   this.onEnterFrame = function()
   {
      if(shake <= 0)
      {
         delete this.onEnterFrame;
         return;
      }
      if(doShake)
      {
         this._y = shake;
         doShake = false;
         shake--;
      }
      else
      {
         this._y = 0;
         doShake = true;
      }
   };
}
function dropFridge()
{
   fridge.velY = 0;
   fridge.onEnterFrame = function()
   {
      this.velY += 1;
      this._y += this.velY;
      if(this._y >= 1643)
      {
         this._y = 1643;
         shakeScene();
         this.velX = -18;
         this.velY = -46;
         this.wait = 0;
         this.neg = 1;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 126)
            {
               this.velY += 1;
               this._x += this.velX;
               this._y += this.velY;
               this._rotation += 2;
               if(this.hit.hitTest(char.hit) && !char.hurting)
               {
                  _root.showSound("whack", char._x, char._y - 50);
                  char.hurting = true;
                  char.ground = baseGround;
                  char.jumping = true;
                  char.charState = "jump";
                  char.avatar.gotoAndPlay("hurt");
                  char.spin = -8;
                  char.vSpeed = -15;
                  char.speed = -20;
                  pCrane.id = null;
                  char.currentHit = null;
               }
               if(this._x < -200)
               {
                  delete this.onEnterFrame;
                  this._visible = false;
               }
            }
            else if(this.wait > 96)
            {
               this._y += (1570 - this._y) / 8;
            }
            else if(this.wait > 60)
            {
               this.neg *= -1;
               this._x += this.neg * 2;
            }
         };
      }
   };
}
function smash1()
{
   magnetOff = true;
   delete shaker.onEnterFrame;
   _root.takeClick._visible = true;
   panWait = 0;
   checkPan.onEnterFrame = function()
   {
      panWait++;
      if(panWait > 270)
      {
         _root.takeClick._visible = false;
         pCrane.id = "hit";
         delete this.onEnterFrame;
         char1.targetFunction = function()
         {
            stompWait = shakeWait = 124;
         };
         stompWait = 93;
         shaker.onEnterFrame = function()
         {
            if(!pausedGame)
            {
               stompWait++;
               if(stompWait > 124)
               {
                  stompWait = 0;
                  char1.action("hurl");
                  can = ThrowCan.duplicateMovieClip("can" + getNextHighestDepth(), getNextHighestDepth());
                  can._x = char1._x;
                  can._y = char1._y;
                  can._alpha = 0;
                  can.wait = 0;
                  can.onEnterFrame = function()
                  {
                     if(!pausedGame)
                     {
                        this.wait++;
                        if(this.wait > 22)
                        {
                           this.velY += 1;
                           this._x += this.velX;
                           this._y += this.velY;
                           this._rotation += 2;
                           if(this._y > downLimit + 100)
                           {
                              this.removeMovieClip();
                           }
                        }
                        else if(this.wait > 21)
                        {
                           this.velX = (char._x - this._x) / 30;
                           this.velY = -10 + (char._y - 200 - this._y) / 30;
                        }
                        else
                        {
                           this._y += (1530 - this._y) / 8;
                           if(this._alpha < 100)
                           {
                              this._alpha += 10;
                           }
                        }
                     }
                  };
               }
               if(char._x < char1._x)
               {
                  char1._xscale = char1.charScale;
               }
               else
               {
                  char1._xscale = -char1.charScale;
               }
            }
         };
      }
      else if(panWait > 174)
      {
         panChar = char;
      }
      else if(panWait > 38)
      {
         if(!bossDown)
         {
            bossDown = true;
            char1.action("smash");
            _root.showSound("crunch", char1._x, char1._y - 50);
         }
         if(char1.charState == "stand")
         {
            char1.action("hurl");
            char1.avatar.head._yscale = char1.avatar.hair._yscale = char1.avatar.pack._yscale = 100;
            _root.takeClick._visible = true;
         }
      }
      else if(panWait > 20)
      {
         if(!droppedFridge)
         {
            droppedFridge = true;
            dropFridge();
         }
      }
      else
      {
         panChar = char1;
      }
   };
}
function smash2()
{
   knobs._visible = false;
   delete shaker.onEnterFrame;
   _root.takeClick._visible = true;
   panWait = 0;
   bossDown = false;
   hood.velY = 0;
   hood.neg = 1;
   checkPan.onEnterFrame = function()
   {
      panWait++;
      if(panWait > 230)
      {
         _root.takeClick._visible = false;
         delete this.onEnterFrame;
      }
      else if(panWait > 200)
      {
         panChar = char;
      }
      else if(panWait > 100)
      {
         if(char1._y < 1643)
         {
            hood.velY += 1;
            char1._y = char1.ground += hood.velY;
         }
         else
         {
            char1._y = char1.ground = 1643;
         }
         if(char1.charState == "stand")
         {
            _root.takeClick._visible = true;
            char1.action("dizzy");
            char1.targetFunction = function()
            {
               char.action("handcuff");
               char.avatar.completeEvent("beatBoss5");
            };
         }
      }
      else if(panWait > 40)
      {
         if(hood._y > 1260)
         {
            hood.velY -= 1;
            hood._y = char1._y = char1.ground += hood.velY;
            if(hood._y < 1350 && !bossDown)
            {
               bossDown = true;
               char1.action("smash");
               _root.showSound("crunch", char1._x, char1._y - 50);
            }
         }
         else
         {
            hood.velY = 0;
            hood._y = char1._y = char1.ground = 1260;
         }
      }
      else
      {
         panChar = char1;
         hood.neg *= -1;
         hood._x += hood.neg * 3;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 12412992, 15383296, "squint", "prisoner3", "shadowScar", 1, "prisoner3", "prisoner1", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.interaction = "none";
   char2.createNPC(100, 100, 0, 0, "specific", 0, null, 16769649, 7614222, "open", 10, 1, "policeman", 39, "policeman", "policeman", 1, 1, 1, "policeman");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 13274191, 5586989, "open", "rat", "mustache2", "policeman", 44, "policeman", "policeman", 1, 1, 1, "policeman");
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2115;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2754;
upLimit = 0;
downLimit = 2154;
roomName = "The Junkyard";
roomNo = 93;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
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
