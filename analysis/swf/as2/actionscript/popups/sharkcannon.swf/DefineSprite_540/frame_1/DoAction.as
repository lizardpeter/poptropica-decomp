function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.nextFrame();
   char._xscale *= -1;
   _parent.nextFrame();
}
function rotateCannon()
{
   cannon.delX = _xmouse - cannon._x;
   cannon.delY = _ymouse - cannon._y;
   radians = Math.atan(cannon.delY / cannon.delX);
   if(cannon.delY > 0)
   {
      radians = 0;
   }
   if(cannon.delX < 0)
   {
      radians += 3.141592653589793;
   }
   if(radians < -1.0471975511965976 || radians > 3.141592653589793)
   {
      radians = -1.0471975511965976;
   }
   else if(radians > -0.1308996938995747)
   {
      radians = -0.1308996938995747;
   }
   cannon._rotation = 180 * radians / 3.141592653589793;
   wheel._rotation = cannon._rotation * 2;
   lineClip.clear();
   lineClip.lineStyle(6,6510892);
   lineClip.moveTo(wheel._x - 10,wheel._y);
   lineClip.lineTo(wheel._x + 145,wheel._y - 125);
   lineClip.lineTo(cannon._x + 200 * Math.cos(radians),cannon._y + 200 * Math.sin(radians));
   lineClip.lineStyle(4,12035666);
   lineClip.moveTo(wheel._x - 10,wheel._y);
   lineClip.lineTo(wheel._x + 145,wheel._y - 125);
   lineClip.lineTo(cannon._x + 200 * Math.cos(radians),cannon._y + 200 * Math.sin(radians));
}
function fire()
{
   cannon.play();
   j = 1;
   while(j <= 20)
   {
      if(havePotion)
      {
         smoke = attachMovie("SplashGreen","smoke" + j,j + 1000);
      }
      else
      {
         smoke = attachMovie("Splash","smoke" + j,j + 1000);
      }
      smoke._x = cannon._x + cannonLength * Math.cos(radians);
      smoke._y = cannon._y + cannonLength * Math.sin(radians);
      smoke._xscale = smoke._yscale = Math.random() * 400 + 400;
      smoke._alpha = Math.random() * 25 + 50;
      smoke.velX = force * Math.cos(radians) / 3 + Math.random() * 14 - 7;
      smoke.velY = force * Math.sin(radians) / 3 + Math.random() * 14 - 7;
      smoke.onEnterFrame = function()
      {
         this.velX *= damp;
         this.velY *= damp;
         this._x += this.velX;
         this._y += this.velY;
         this._alpha -= 5;
         if(this._alpha < 0)
         {
            this.removeMovieClip();
         }
      };
      j++;
   }
   ballCount++;
   clip = attachMovie("Ball","ball" + ballCount,ballCount);
   if(havePotion)
   {
      clip.potioned = true;
      clip.nextFrame();
      _root.camera.scene.char.avatar.completeEvent("usedPotion");
      _root.camera.scene.char.avatar.deleteItem(14);
      _root.camera.scene.char2.interaction = "phrase";
      _root.camera.scene.char2.talkyText = "Thanks for your help! The fishing\nindustry is back in business!";
      delete _root.camera.scene.booga.onEnterFrame;
      _root.camera.scene.booga._visible = false;
      _root.camera.scene.boogaWall.id = null;
      _root.camera.scene.bubbles.nextFrame();
      havePotion = false;
   }
   clip._x = cannon._x + cannonLength * Math.cos(radians);
   clip._y = cannon._y + cannonLength * Math.sin(radians);
   clip.fired = true;
   clip.velX = force * Math.cos(radians);
   clip.velY = force * Math.sin(radians);
   clip.spin = Math.random() * 15 + 5;
   clip.gravity = gravity;
   clip.onEnterFrame = function()
   {
      if(this.potioned && Math.random() < 0.5)
      {
         splashDepth++;
         smoke = attachMovie("SplashGreen","smoke" + splashDepth,splashDepth);
         smoke._x = this._x + Math.random() * 6 - 3;
         smoke._y = this._y + Math.random() * 6 - 3;
         smoke._xscale = smoke._yscale = Math.random() * 400 + 600;
         smoke._alpha = Math.random() * 25 + 50;
         smoke.velY = 0;
         smoke.onEnterFrame = function()
         {
            this.velY += -0.2;
            this._x += this.velX;
            this._y += this.velY;
            this._alpha -= 3;
            if(this._alpha < 0)
            {
               this.removeMovieClip();
            }
         };
      }
      this._rotation += this.spin;
      this.velY += this.gravity;
      this._x += this.velX;
      this._y += this.velY;
      if(this.landed)
      {
         this.velY = (ground - this._y) / 4;
         if(!booga.jumping && !booga.sick && !usedPotion)
         {
            booga._x = this._x + 180;
            booga.velY = -65;
            booga.play();
            booga.jumping = true;
            booga.onEnterFrame = function()
            {
               this.velY += gravity;
               this._y += this.velY;
               this._x -= 4;
               this._rotation -= 0.5;
               if(this._y >= boogaStartY)
               {
                  delete this.onEnterFrame;
                  this._y = boogaStartY;
                  this._rotation = 10;
                  this.jumping = false;
               }
            };
         }
      }
      else if(this._y > ground + 10)
      {
         if(!this.landed)
         {
            wave = this._parent.attachMovie("Wave","wave0",fgDepth + 1);
            wave._x = this._x;
            wave._alpha = 50;
            wave._y = ground;
            wave.onEnterFrame = function()
            {
               this._alpha -= 5;
               this._xscale = this._yscale += 10;
               if(this._alpha < 0)
               {
                  this.removeMovieClip();
               }
            };
            i = 1;
            while(i <= Math.round(Math.random() * 10 + 10))
            {
               splash = this._parent.attachMovie("Splash","splash" + i,i + splashDepth);
               splash._x = this._x;
               splash._xscale = splash._yscale = Math.random() * 100 + 150;
               splash._alpha = Math.random() * 50 + 25;
               splash._y = ground;
               splash.velX = this.velX / 8 + Math.random() * 10 - 5;
               splash.velY = (- this.velY) / 4 + Math.random() * 16 - 8;
               splash.onEnterFrame = function()
               {
                  this.velY += gravity;
                  this._x += this.velX;
                  this._y += this.velY;
                  if(this._y > ground)
                  {
                     this.removeMovieClip();
                  }
               };
               i++;
            }
            this.velX = 0;
            this.gravity = 0;
            this.spin = 0;
            this.landed = true;
         }
      }
      if(this.hitTest(booga.hit))
      {
         if(this.potioned)
         {
            booga.sick = true;
         }
         this.removeMovieClip();
      }
   };
}
function boogaSplash()
{
   i = 1;
   while(i <= Math.round(Math.random() * 10 + 40))
   {
      splash = attachMovie("Splash","splash" + i,i + splashDepth);
      splash._x = booga._x + Math.random() * 250 - 150;
      splash._xscale = splash._yscale = Math.random() * 100 + 350;
      splash._alpha = Math.random() * 50 + 25;
      splash._y = ground;
      splash.velX = Math.random() * 20 - 10;
      splash.velY = Math.random() * 20 - 20;
      splash.onEnterFrame = function()
      {
         this.velY += gravity;
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > ground)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
baseGround = char._y;
gravity = 1.5;
cannonLength = 207;
force = 40;
gravity = 2;
ground = 1125;
crocGround = ground - 5;
holdingBall = false;
ballCount = 0;
damp = 0.9;
boogaStartY = booga._y;
splashDepth = 20000;
if(_root.camera.scene.char.avatar.checkItem(14))
{
   havePotion = true;
}
if(_root.camera.scene.char.avatar.checkEvent("usedPotion"))
{
   usedPotion = true;
}
booga.swapDepths(9000);
fg.swapDepths(10000);
booga._rotation = 10;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
};
onEnterFrame = rotateCannon;
this.onPress = fire;
