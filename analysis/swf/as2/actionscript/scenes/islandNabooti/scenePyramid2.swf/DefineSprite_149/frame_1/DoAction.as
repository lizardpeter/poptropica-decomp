function init()
{
   h1.id = h3.id = h4.id = null;
   p2.id = null;
   if(!char.avatar.checkEvent("droppedRope"))
   {
      rope._visible = ropeExit._visible = false;
      ropeHit.id = null;
   }
   scorpion.speed = 0;
   scorpion.accel = 0;
   scorpion.t = 0;
   scorpion.startY = scorpion._y;
   scorpion.onEnterFrame = function()
   {
      if(panChar == char)
      {
         if(char.currentHit == scorpionGround)
         {
            if(char._x < this._x - 20)
            {
               this.accel = -3;
            }
            else if(char._x > this._x + 20)
            {
               this.accel = 3;
            }
            else
            {
               this.accel = 0;
            }
         }
         else if(scorpionGround._x < this._x - 50)
         {
            this.accel = -3;
         }
         else if(scorpionGround._x > this._x + 50)
         {
            this.accel = 3;
         }
         else
         {
            this.accel = 0;
         }
         this.speed += this.accel;
         this.speed *= 0.8;
         this._x += this.speed;
         this._xscale = -100 * this.speed / Math.abs(this.speed);
         this.t += this.speed / 10;
         this._y = this.startY + 2 * Math.sin(this.t);
      }
   };
}
function init2()
{
}
function turnPlatform(num)
{
   this["tp" + num]._rotation += 90;
   this["platform" + num]._rotation += 90;
   if(this["p" + num].id == null)
   {
      this["p" + num].id = "hit";
   }
   else
   {
      this["p" + num].id = null;
   }
   if(this["h" + num].id == null)
   {
      this["h" + num].id = "hit";
   }
   else
   {
      this["h" + num].id = null;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",0,null,16769649,15383296,"squint",10,1,1,"agentGirl","agent1",1,1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 985;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4498;
upLimit = 0;
downLimit = 972;
roomName = "Pyramid 2";
roomNo = 126;
hasItems = false;
signTarget.onRollOver = _root.useArrow;
signTarget.onRelease = function()
{
   char.clickClipTarget(this);
};
signTarget.targetFunction = function()
{
   _root.popup("nabootiplatforms.swf",true);
};
_root.makeBackground();
var Chars = new Array();
numChars = 0;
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
