function init()
{
   if(char.avatar.checkEvent("beatSpy"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      machine._visible = false;
      mp.id = null;
      for(i = 1; i <= 4; i++)
      {
         this["sphere" + i]._visible = false;
      }
   }
   else
   {
   }
}
function init2()
{
   if(!char.avatar.checkEvent("beatSpy"))
   {
      panWait = 0;
      _root.takeClick._visible = true;
      teleporterExit._visible = false;
      char._xscale = char.charScale;
      createEmptyMovieClip("checkPan", 700);
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 680)
         {
            delete this.onEnterFrame;
            startBot();
         }
         else if(panWait == 315)
         {
            _root.manualSay(char1, "That's right! And thanks\nto you, I'm back in\ncontrol of my satellite!");
            char1.sayFunction = function()
            {
               _root.manualSay(char1, "Now I'll vaporize\nthe hair of everyone\nin Poptropica!");
               char1.sayFunction = function()
               {
                  char1.sayFunction = null;
                  char1.isChar = true;
                  char1.clickClipTarget(doorTarget);
                  doorTarget.targetFunction = function()
                  {
                     door.play();
                     char1.onEnterFrame = function()
                     {
                        if(this._alpha > 0)
                        {
                           this._alpha -= 10;
                        }
                        else
                        {
                           delete char1.onEnterFrame;
                           char1._visible = false;
                        }
                     };
                  };
               };
            };
         }
         else if(panWait == 300)
         {
            panChar = char1;
         }
         else if(panWait == 215)
         {
            _root.manualSay(char, "Director D.!? You're\nbehind all this?!!!");
         }
         else if(panWait == 200)
         {
            panChar = char;
         }
         else if(panWait == 45)
         {
            _root.manualSay(char1, "Bwaa ha ha ha!\nI won't need this\nridiculous toupee anymore!");
            char1.sayFunction = function()
            {
               char1.sayFunction = null;
               char1.avatar.hairFrame = "bald";
               char1.avatar.hair.gotoAndStop(char1.avatar.hairFrame);
               char1.action("pop");
            };
         }
         else if(panWait == 30)
         {
            panChar = char1;
         }
      };
   }
}
function startBot()
{
   panWait = 0;
   panChar = botDoor;
   _root.takeClick._visible = true;
   checkPan.onEnterFrame = function()
   {
      panWait++;
      if(panWait > 70)
      {
         delete this.onEnterFrame;
         panChar = char;
         _root.takeClick._visible = false;
         teleporter.onEnterFrame = function()
         {
            if(this._alpha > 0)
            {
               this._alpha -= 5;
            }
            else
            {
               delete this.onEnterFrame;
            }
         };
      }
      else if(panWait == 30)
      {
         botDoor.play();
      }
   };
}
function startMachine()
{
   char1.onEnterFrame = function()
   {
      this._x = machine._x;
      this._y = machine._y + 250;
   };
   panChar = char1;
   panWait = 0;
   _root.takeClick._visible = true;
   checkPan.onEnterFrame = function()
   {
      panWait++;
      if(panWait > 160)
      {
         delete this.onEnterFrame;
         panChar = char;
         _root.takeClick._visible = false;
         machine.lifting = false;
         machine.swapDepths(machineBase);
      }
      else if(panWait == 130)
      {
         machine.lifting = true;
         machine.wait = 0;
         machine.laserWait = 0;
         machine.onEnterFrame = function()
         {
            if(this.lifting)
            {
               this.targetY = 650;
               this.targetX = 1400;
            }
            else
            {
               this.targetX = char._x;
               this.targetY = char._y - 450;
            }
            if(this.targetX < 230)
            {
               this.targetX = 230;
            }
            else if(this.targetX > rightLimit - 230)
            {
               this.targetX = rightLimit - 230;
            }
            this.delX = this.targetX - this._x;
            this.delY = this.targetY - this._y;
            this.dist = Math.sqrt(this.delX * this.delX + this.delY * this.delY);
            this.rad = Math.atan(this.delY / this.delX);
            if(this.delX >= 0)
            {
               this.rad += 3.141592653589793;
            }
            this.accelX = -1 * Math.cos(this.rad);
            this.accelY = -1 * Math.sin(this.rad);
            if(this.dist < 100)
            {
               this.laserWait++;
            }
            if(!this.lifting && this.laserWait > 50)
            {
               this.laserWait = 0;
               laserLine.clear();
               laserLine.lineStyle(10, 16777215, 25);
               laserLine.moveTo(this._x, this._y + 275);
               laserLine.lineTo(char._x, char._y - 50);
               laserLine.lineStyle(5, 16755543);
               laserLine.moveTo(this._x, this._y + 275);
               laserLine.lineTo(char._x, char._y - 50);
               char.hurting = true;
               char.ground = baseGround;
               char.jumping = true;
               char.charState = "jump";
               char.avatar.gotoAndPlay("hurt");
               char.spin = -3;
               char.vSpeed = -10;
               _root.showSound("zap", char._x, char._y - 50);
               char.avatar.hair._alpha = -500;
            }
            else
            {
               laserLine.clear();
            }
            if(this.crashing)
            {
               this.velX = 0;
               this.velY = 2;
               this.wait++;
               if(this.wait > 50)
               {
                  this.wait = 0;
                  mp.id = "hit";
                  this.crashing = false;
                  this._x += Math.random() * 2 - 1;
               }
            }
            else
            {
               this.velX += this.accelX;
               this.velY += this.accelY;
            }
            this.velX *= 0.9;
            this.velY *= 0.9;
            this._x += this.velX;
            this._y += this.velY;
            if(this._y < 50)
            {
               if(!this.crashing)
               {
                  machine.crash();
                  if(char.currentHit == mp)
                  {
                     char.currentHit = null;
                     mp.id = null;
                     char.hurting = true;
                     char.ground = baseGround;
                     char.jumping = true;
                     char.charState = "jump";
                     char.avatar.gotoAndPlay("hurt");
                     char.spin = -6;
                     char.vSpeed = 5;
                  }
               }
               this.crashing = true;
            }
            this._rotation += (this.velX - this._rotation) / 4;
            mp._x = this._x;
            mp._y = this._y;
            mp.speed = this.velX;
            mp._rotation = this._rotation;
         };
         createEmptyMovieClip("checkHair", getNextHighestDepth());
         checkHair.onEnterFrame = function()
         {
            if(char.avatar.hair._alpha < 100)
            {
               char.avatar.hair._alpha += 5;
            }
         };
      }
      else if(panWait == 120)
      {
         machine.lights.play();
      }
      else if(panWait == 15)
      {
         _root.manualSay(char1, "You little pest!\nYou'll pay for this!");
      }
   };
}
function checkOrbs()
{
   if(numOrbs > 0)
   {
      startBot();
   }
   else
   {
      startMachine();
   }
}
function destroyMachine()
{
   panChar = char1;
   panWait = 0;
   _root.takeClick._visible = true;
   checkPan.onEnterFrame = function()
   {
      panWait++;
      if(panWait > 250)
      {
         char.avatar.completeEvent("beatSpy");
         delete this.onEnterFrame;
         char.exitRoom(endExit);
      }
      else if(panWait == 200)
      {
         char.airControl = false;
         char.action("celebrate");
      }
      else if(panWait == 180)
      {
         panChar = char;
      }
      else if(panWait == 60)
      {
         _root.manualSay(char1, "Aaaaaaaaaaaahhhhh!\nI give up! I give up!");
      }
      if(panWait < 180)
      {
         panChar = char1;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 5987163, "squint", 14, 1, 1, "tailor", "directorD", "SS", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1640;
gravity = 0.8;
leftLimit = 0;
rightLimit = 2792;
upLimit = 0;
downLimit = 1590;
roomName = "Satellite";
roomNo = 39;
hasItems = false;
numOrbs = 4;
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
