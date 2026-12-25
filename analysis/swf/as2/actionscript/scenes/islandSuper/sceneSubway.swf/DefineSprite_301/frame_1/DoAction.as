function init()
{
   i = 1;
   while(i <= 4)
   {
      this["light" + i]._visible = false;
      i++;
   }
   if(char.avatar.checkEvent("beatBoss2"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
   }
   else
   {
      char1.id = "hit";
      char1.funcName = "enemyHit";
      char1.hitSpin = -12;
      char1.hitVSpeed = -10;
      char1.hitSpeed = 15;
      char1.comicSound = "whack";
      char1.lastX = char1._x;
      char1.nextX = 2848;
      char1.chooseTarget = function()
      {
         overCharge = false;
         tornadoCount = 10;
         if(curStage > 1)
         {
            canTornado = true;
         }
      };
      createEmptyMovieClip("tornadoCheck",getNextHighestDepth());
      createEmptyMovieClip("chargeCheck",getNextHighestDepth());
      chargeCheck.onEnterFrame = function()
      {
         if(bossDown)
         {
            if(!char1.hurting)
            {
               delete this.onEnterFrame;
               char1.action("dizzy");
               char1.id = null;
               char1.targetHor = false;
               char1.targetX = char1._x;
               char1.speed = 0;
               char1.targetFunction = function()
               {
                  char.action("handcuff");
                  char.avatar.completeEvent("beatBoss2");
               };
            }
         }
         else
         {
            if(char1._x > rightLimit - 200)
            {
               char1.targetX = rightLimit - 300;
               char1.targetHor = true;
            }
            else if(char1._x < 200)
            {
               char1.targetX = 300;
               char1.targetHor = true;
            }
            else if(Math.abs(char1._x - char._x) < 290 && !char.hurting)
            {
               if(char1.maxSpeed == char1.walkMaxSpeed)
               {
                  char1.speed = 0;
                  char1.targetX = char1._x;
               }
               char1.maxSpeed = char1.runMaxSpeed;
               walkWait = 0;
               if(char1.speed == 0)
               {
                  if(char1.charState == "stand")
                  {
                     char1.avatar.head.mouth.gotoAndStop("prisoner3");
                     if(overCharge)
                     {
                        char1.action("angry");
                        maxChargeWait = 25;
                     }
                     else
                     {
                        char1.action("stomp");
                        maxChargeWait = 10;
                     }
                  }
                  chargeWait++;
                  if(chargeWait > maxChargeWait)
                  {
                     chargeWait = 0;
                     if(char1._x > char._x)
                     {
                        if(overCharge)
                        {
                           overCharge = false;
                           char1.targetX = char1.nextX;
                        }
                        else
                        {
                           char1.targetX = char._x - 50;
                        }
                     }
                     else
                     {
                        char1.targetX = char._x + 50;
                        overCharge = true;
                     }
                  }
                  if(char1._x > char._x)
                  {
                     char1._xscale = char1.charScale;
                  }
                  else
                  {
                     char1._xscale = - char1.charScale;
                  }
               }
               char1.targetHor = true;
            }
            else if(char.hurting)
            {
               char1.targetX = char1.lastX;
            }
            else
            {
               walkWait++;
               if(walkWait > 60 && canWalk)
               {
                  walkWait = 0;
                  walkNeg *= -1;
                  char1.maxSpeed = char1.walkMaxSpeed;
                  char1.targetX = char1.lastX + walkNeg * 200;
                  char1.targetHor = true;
               }
            }
            if(char1._x < char1.targetX && char1.speed < 0 || char1._x > char1.targetX && char1.speed > 0)
            {
               char1.targetHor = false;
               char1.targetX = char1._x;
            }
            if(char1._x < 1713 && char1.lastX > 1713)
            {
               char1.lastX = 1713;
               char1.nextX = 756;
               curStage = 3;
               canTornado = true;
            }
            else if(char1._x < 2848 && char1.lastX > 2848)
            {
               char1.lastX = 2848;
               char1.nextX = 1713;
               curStage = 2;
               canTornado = true;
            }
         }
      };
   }
   shakeWait = 0;
   movementWait = -139.5;
   createEmptyMovieClip("waiter",getNextHighestDepth());
   waiter.onEnterFrame = function()
   {
      movementWait++;
      if(movementWait > 310 && movement.targetSpeed > 0)
      {
         movementWait = -155;
         movement.targetSpeed = 0;
         i = 1;
         while(i <= 4)
         {
            this._parent["exit" + i]._visible = true;
            this._parent["light" + i]._visible = false;
            i++;
         }
      }
      else if(movementWait > 31 && movement.targetSpeed == 0)
      {
         movement.targetSpeed = 30;
         i = 1;
         while(i <= 4)
         {
            this._parent["exit" + i]._visible = false;
            this._parent["light" + i]._visible = true;
            i++;
         }
      }
      if(movement.targetSpeed > 0)
      {
         shakeWait++;
         if(shakeWait > 30)
         {
            shakeWait = 0;
            shakeScene();
         }
      }
   };
}
function init2()
{
   if(!char.avatar.checkEvent("beatBoss2"))
   {
      panWait = 0;
      _root.takeClick._visible = true;
      createEmptyMovieClip("checkPan",getNextHighestDepth());
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 160)
         {
            canWalk = true;
            _root.takeClick._visible = false;
            delete this.onEnterFrame;
         }
         else if(panWait > 110)
         {
            panChar = char;
         }
         else if(panWait > 70 && !posedBoss)
         {
            posedBoss = true;
            char1.action("angry");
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
   _root.popup("supernews.swf",false);
}
function tornado()
{
   canTornado = false;
   neg = 1;
   tornadoWait = -10;
   tornadoCount = 0;
   tornadoCheck.onEnterFrame = function()
   {
      tornadoWait++;
      if(tornadoWait > 4)
      {
         tornadoWait = 0;
         char1.speed = neg * char1.runMaxSpeed;
         char1.targetX = char1._x + neg * 800;
         neg *= -1;
         tornadoCount++;
         if(tornadoCount > 4)
         {
            char1.targetX = char1.lastX;
            delete this.onEnterFrame;
         }
      }
   };
}
function shakeScene()
{
   shake = 3;
   doShake = true;
   this.onEnterFrame = function()
   {
      if(shake <= 0)
      {
         delete this.onEnterFrame;
         return undefined;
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
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,16046256,4835103,"squint","prisoner4","shadow1",1,"prisoner6","prisoner1",1,1,"moneybag",1,1);
   char1.avatar.nextFrame();
   char1.maxSpeed = char1.runMaxSpeed;
   char1.speedFactor = 2;
   char1.speeding = true;
   char1.avatar.meanEyes();
   char1.interaction = "none";
   _root.nextFrame();
}
baseGround = 419;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4370;
upLimit = 0;
downLimit = 480;
roomName = "Subway Train";
roomNo = 102;
hasItems = false;
chargeWait = 0;
overCharge = false;
maxChargeWait = 10;
curStage = 1;
walkWait = 0;
walkNeg = 1;
puddle.onEnterFrame = function()
{
   if(this.hitTest(char.avatar.hit) && !char.hurting && Math.abs(char.speed) > 6)
   {
      char.hurting = true;
      char.ground = baseGround;
      char.jumping = true;
      char.charState = "jump";
      char.avatar.gotoAndPlay("hurt");
      char.spin = -6;
      char.vSpeed = -10;
      _root.showSound("splat",char._x,char._y);
   }
   if(this.hitTest(char1.avatar.hit) && !char1.hurting && char1.speed != 0)
   {
      _root.takeClick._visible = true;
      panChar = char1;
      _root.showSound("splat",char1._x,char1._y);
      char1.hurting = true;
      char1.ground = baseGround;
      char1.jumping = true;
      char1.charState = "jump";
      char1.avatar.gotoAndPlay("hurt");
      char1.spin = -6;
      char1.vSpeed = -10;
      char1.targetVer = false;
      char1.targetHor = false;
      if(char1.speed < -8)
      {
         char1.speed = -8;
      }
      else if(char1.speed > 8)
      {
         char1.speed = 8;
      }
      bossDown = true;
      panWait = 0;
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 60)
         {
            delete this.onEnterFrame;
            panChar = char;
            _root.takeClick._visible = false;
         }
      };
   }
};
_root.makeBackground();
var Chars = new Array();
numChars = 1;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
