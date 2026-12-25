function init()
{
   if(char.avatar.gender == 0)
   {
      doorBoys._visible = false;
   }
   else
   {
      doorGirls._visible = false;
   }
   Rock.id = null;
   stone.startX = stone._x;
   if(char.avatar.checkEvent("beatBoss3"))
   {
      clearDebris();
      delete char3.onEnterFrame;
      loader3.unloadClip(char3);
      char2.talkyText = "Thanks for your help.\nI'll secure the area.";
      stone.id = null;
      stone._visible = false;
   }
   else
   {
      throwWait = 0;
      createEmptyMovieClip("checkThrow", getNextHighestDepth());
      checkThrow.onEnterFrame = throwRocks;
   }
   if(char.avatar.checkItem(54))
   {
      char1.talkyText = "Enjoy your hot dog.";
   }
   else
   {
      char1.sayFunction = function()
      {
         char.avatar.getItem(54);
         _root.pickedItem = 54;
         _root.popup("getcard.swf");
         char1.sayFunction = null;
         char1.talkyText = "Enjoy your hot dog.";
      };
   }
}
function init2()
{
   if(!char.avatar.checkEvent("beatBoss3"))
   {
      panWait = 0;
      _root.takeClick._visible = true;
      createEmptyMovieClip("checkPan", getNextHighestDepth());
      checkPan.onEnterFrame = function()
      {
         panWait++;
         if(panWait > 139.5)
         {
            _root.takeClick._visible = false;
            delete this.onEnterFrame;
         }
         else if(panWait > 124)
         {
            panChar = char;
         }
         else if(panWait > 46.5 && !posedBoss)
         {
            posedBoss = true;
            char3.action("focus");
            startDebris();
         }
         else if(panWait > 15)
         {
            panChar = char3;
         }
      };
   }
}
function captureVillain()
{
   _root.popup("supernews.swf", false);
}
function throwRocks()
{
   if(Rock._alpha < 100)
   {
      Rock._alpha += 5;
   }
   if(canThrow)
   {
      throwWait++;
   }
   if(throwWait > 30 && char._x > 950 && char._x < 1840)
   {
      canThrow = false;
      throwWait = 0;
      char3.action("focus");
      Rock._alpha = -50;
      rock = Rock.duplicateMovieClip("rock" + getNextHighestDepth(), getNextHighestDepth());
      rock.targetY = rock._y - 150;
      rock._alpha = 100;
      rock.shake = 0;
      rock.canShake = true;
      rock.onEnterFrame = function()
      {
         if(this._y > this.targetY + 1)
         {
            this._y += (this.targetY - this._y) / 8;
            if(this.canShake)
            {
               this.canShake = false;
               this.shake += 0.5;
               this._rotation = this.shake;
            }
            else
            {
               rock.canShake = true;
               this._rotation = 0;
            }
         }
         else
         {
            this.velX = 0;
            this.velY = 0;
            Rock2._x = Rock3._x = this._x;
            Rock2._y = Rock3._y = this._y;
            Rock2._visible = Rock3._visible = true;
            Rock2.targetClip = this;
            Rock3.targetClip = Rock2;
            Rock2.onEnterFrame = Rock3.onEnterFrame = function()
            {
               this._x += (this.targetClip._x - this._x) / 4;
               this._y += (this.targetClip._y - this._y) / 4;
            };
            this.onEnterFrame = function()
            {
               this.delX = char._x - this._x;
               this.delY = char._y - 50 - this._y;
               this.rad = Math.atan(this.delY / this.delX);
               if(this.delX >= 0)
               {
                  this.rad += 3.141592653589793;
               }
               this._rotation += 5;
               this.accelX = -2 * Math.cos(this.rad);
               this.accelY = -2 * Math.sin(this.rad);
               this.velX += this.accelX;
               this.velY += this.accelY;
               this.velX *= 0.95;
               this.velY *= 0.95;
               this._x += this.velX;
               this._y += this.velY;
               if(this._y > 940)
               {
                  this.chooseTarget();
               }
               if(this.hit.hitTest(char3.avatar.hit))
               {
                  if(this != rock)
                  {
                     rock.removeMovieClip();
                  }
                  Rock._alpha = 100;
                  this.chooseTarget();
                  _root.takeClick._visible = true;
                  panChar = char3;
                  char3.action("angry");
                  throwWait = 0;
                  checkThrow.onEnterFrame = function()
                  {
                     throwWait++;
                     if(throwWait > 90)
                     {
                        throwWait = 62;
                        panChar = char;
                        checkThrow.onEnterFrame = bendEarth;
                        _root.takeClick._visible = false;
                     }
                  };
               }
            };
         }
      };
   }
}
function bendEarth()
{
   throwWait++;
   if(throwWait > 77.5 && char._x > 950 && char._x < 1840)
   {
      throwWait = 0;
      char3.action("focus");
      earth = earths.Earth.duplicateMovieClip("earth" + earths.getNextHighestDepth(), earths.getNextHighestDepth());
      earth._x = earth.startX = char._x;
      earth.canShake = true;
      earth.shake = 8;
      earth.onEnterFrame = function()
      {
         if(this.canShake && this.shake > 0)
         {
            this.canShake = false;
            this._x = this.startX + this.shake;
            this.shake -= 1;
         }
         else
         {
            this.canShake = true;
            this._x = this.startX;
         }
         if(this.hit.hitTest(char.hit) && this._currentframe > 13 && this._currentframe < 23 && !char.hurting)
         {
            _root.showSound("thump", char._x, char._y - 50, 3);
            char.hurting = true;
            char.ground = baseGround;
            char.jumping = true;
            char.charState = "jump";
            char.avatar.gotoAndPlay("hurt");
            char.spin = -4;
            char.vSpeed = -25;
            char.speed = char._x - this._x;
         }
         if(this.hit.hitTest(stone.hit) && this._currentframe > 13 && this._currentframe < 23)
         {
            stone.ground = baseGround;
            stone.vSpeed = -35;
            stone.speed = stone._x - this._x;
            if(stone.speed < -12)
            {
               stone.speed = -12;
            }
            else if(stone.speed > 12)
            {
               stone.speed = 12;
            }
         }
         if(stone.hit.hitTest(char3.hit) && stone.vSpeed != 0 && !bossDown)
         {
            _root.showSound("pow", stone._x, stone._y - 50);
            clearDebris();
            stone.play();
            bossDown = true;
            char3.checkHits = true;
            char3.hurting = true;
            char3.ground = baseGround;
            char3.jumping = true;
            char3.charState = "jump";
            char3.avatar.gotoAndPlay("hurt");
            char3.spin = -12;
            char3.vSpeed = -10;
            char3.speed = 5;
            panChar = char3;
            _root.takeClick._visible = true;
            checkThrow.onEnterFrame = function()
            {
               char3.targetX = char3._x;
               if(char3.charState == "stand")
               {
                  panChar = char;
                  _root.takeClick._visible = false;
                  char3.action("dizzy");
                  char3.targetFunction = function()
                  {
                     char.action("handcuff");
                     char.avatar.completeEvent("beatBoss3");
                  };
                  delete this.onEnterFrame;
               }
            };
         }
      };
   }
   if(stone._x < -50 || stone._x > rightLimit + 50)
   {
      stone._x = stone.startX;
   }
}
function startDebris()
{
   debrisX = char3._x;
   debrisY = char3._y - 75;
   debrisMax = 10;
   for(d = 1; d <= 6; d++)
   {
      debris = this["debris" + d];
      debris.radians = Math.random() * 3.141592653589793 * 2;
      debris.radius = 80;
      debris.targetX = debris._x;
      debris.targetY = debris._y;
      debris.speed = Math.random() * 0.05 + 0.1;
      debris.velX = 0;
      debris.velY = 0;
      debris.onEnterFrame = function()
      {
         this.radians -= this.speed;
         this.targetX = debrisX - this.radius * Math.cos(this.radians);
         this.targetY = debrisY - this.radius * Math.sin(this.radians);
         this._rotation -= 2;
         this.delX = this.targetX - this._x;
         this.delY = this.targetY - this._y;
         this.rad = Math.atan(this.delY / this.delX);
         if(this.delX >= 0)
         {
            this.rad += 3.141592653589793;
         }
         this.accelX = -2 * Math.cos(this.rad);
         this.accelY = -2 * Math.sin(this.rad);
         this.velX += this.accelX;
         this.velY += this.accelY;
         this.velX *= 0.9;
         this.velY *= 0.9;
         this._x += this.velX;
         this._y += this.velY;
         if(this.hitTest(char.hit) && !char.hurting)
         {
            _root.showSound("pow", this._x, this._y);
            char.hurting = true;
            char.ground = baseGround;
            char.jumping = true;
            char.charState = "jump";
            char.avatar.gotoAndPlay("hurt");
            char.spin = -8;
            char.vSpeed = 0;
         }
      };
   }
}
function clearDebris()
{
   for(d = 1; d <= 6; d++)
   {
      debris = this["debris" + d];
      delete debris.onEnterFrame;
      debris._visible = false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "open", "scuba", "mustache2", 1, "hotDogVendor", 1, 1, 1, "tongs", "hotDogVendor", 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, null, 16769649, 3342336, "open", 17, 1, "policeman", 44, "policeman", "policeman", 1, "hotdog", 1, "policeman");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 15984849, 13469445, "squint", "prisoner1", "goatScar", "prisoner1", "prisoner1", "prisoner1", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3.interaction = "none";
   _root.nextFrame();
}
baseGround = 1050;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2770;
upLimit = 0;
downLimit = 994;
roomName = "The City Park";
roomNo = 92;
hasItems = false;
canThrow = true;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 3;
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
