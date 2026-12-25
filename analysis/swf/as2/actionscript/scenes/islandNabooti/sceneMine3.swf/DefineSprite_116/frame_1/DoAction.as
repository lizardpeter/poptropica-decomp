function init()
{
   exitClick._visible = false;
   if(char.avatar.checkEvent("blastedMineWall"))
   {
      hideRock();
      hideWall();
   }
   spill.setMask(spillMask);
   spillMask.onEnterFrame = function()
   {
      if(barrel._x > this._x)
      {
         this._x = barrel._x;
      }
   };
   initSpark();
}
function init2()
{
   sparkleX = 600;
   sparkleY = 630;
   elevator.onEnterFrame = function()
   {
      var _loc2_;
      if(elevatorOn && !pausedGame)
      {
         this._y -= 5;
         cart._y -= 5;
         if(this._y < -50)
         {
            this._y += 900;
            cart._y += 900;
         }
         if(this._y < 655)
         {
            mp1._y = this._y;
         }
         if(cart._y < 655)
         {
            mp2._y = cart._y;
         }
         if(Math.random() < 0.5)
         {
            sparkle = createEmptyMovieClip("sparkle" + getNextHighestDepth(),getNextHighestDepth());
            _loc2_ = new flash.display.BitmapData(2,2,false,4294967040);
            sparkle.attachBitmap(_loc2_,sparkle.getNextHighestDepth());
            sparkle._x = sparkleX + Math.random() * 20 - 10;
            sparkle._y = sparkleY + Math.random() * 20 - 10;
            sparkle.velX = Math.random() * 6 + 3;
            sparkle.velY = Math.random() * 4 + 2;
            sparkle.onEnterFrame = function()
            {
               this.velX *= 0.9;
               this.velY *= 0.9;
               this.velY += 0.2;
               this._x += this.velX;
               this._y += this.velY;
               this._alpha -= 1;
               if(this._y > 726)
               {
                  this.removeMovieClip();
               }
            };
         }
      }
   };
}
function initSpark()
{
   spark._x = spark.startX;
   spark._visible = false;
   spark._alpha = 0;
   spark.wait = 0;
   spark.onEnterFrame = function()
   {
      if(barrel._x > this._x && elevatorOn)
      {
         this.wait++;
         if(this.wait > 40)
         {
            _root.takeClick._visible = true;
            char.mouseFollow = false;
            panChar = spark;
            this._visible = true;
            this.onEnterFrame = function()
            {
               this._rotation = Math.random() * 60;
               this._xscale = this._yscale = Math.random() * 120 + 20;
               this._x += 12;
               if(this._alpha < 100)
               {
                  this._alpha += 10;
               }
               spill._alpha = Math.abs(barrel._x - this._x);
               if(this._x > barrel._x)
               {
                  barrel.nextFrame();
                  this.wait = 0;
                  this._visible = false;
                  this.onEnterFrame = function()
                  {
                     this.wait++;
                     if(this.wait == 20)
                     {
                        panChar = char;
                        _root.takeClick._visible = false;
                     }
                     if(this.wait > 60)
                     {
                        initSpark();
                     }
                  };
               }
            };
         }
      }
      else
      {
         this.wait = 0;
      }
   };
}
function hideRock()
{
   rock._visible = false;
   rockHit1.id = rockHit2.id = null;
}
function hideWall()
{
   if(!char.avatar.checkEvent("blastedMineWall"))
   {
      char.avatar.completeEvent("blastedMineWall");
   }
   wall._visible = false;
   wallHit.id = null;
   exitClick._visible = true;
   char1.talkyText = "Wow! What a blast!";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(300,300,0,0,"specific",1,null,16768401,11184810,"open","scuba","beardShort1","miner2","bald","miner1","miner1",1,"pick",1,"miner1");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1330;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2720;
upLimit = 0;
downLimit = 890;
roomName = "Diamond Mine 3";
roomNo = 114;
hasItems = false;
elevatorOn = true;
btnTarget.hitArea = btnHit;
btnTarget.onRollOver = _root.useArrow;
btnTarget.onRelease = function()
{
   char.clickClipTarget(this);
};
btnTarget.targetFunction = function()
{
   if(elevatorOn)
   {
      elevatorOn = false;
      light._visible = false;
   }
   else
   {
      elevatorOn = true;
      light._visible = true;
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
