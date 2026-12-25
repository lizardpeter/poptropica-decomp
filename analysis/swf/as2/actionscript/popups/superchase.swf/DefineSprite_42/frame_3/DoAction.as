function attachCloud()
{
   cloudCount++;
   cloud = attachMovie("Cloud","cloud" + cloudCount,cloudCount);
   cloud._x = Math.random() * 640 - 320;
   cloud._y = -450;
   cloud._rotation = - this._rotation;
   cloud._xscale = cloud._yscale = Math.random() * 100 + 50;
   if(Math.random() < 0.5)
   {
      cloud._xscale *= -1;
   }
   if(cloud._x > 0)
   {
      char1.targetX = cloud._x - cloud._width / 2 - 100;
   }
   else
   {
      char1.targetX = cloud._x + cloud._width / 2 + 100;
   }
   cloud.onEnterFrame = function()
   {
      this._rotation -= turn;
      this._y += speed;
      if(this._y > 680)
      {
         this.removeMovieClip();
      }
   };
}
function attachBackCloud()
{
   cloudCount++;
   backCloud = attachMovie("Cloud","backCloud" + cloudCount,cloudCount);
   backCloud._x = Math.random() * 640;
   backCloud._y = -450;
   backCloud._rotation = - this._rotation;
   backCloud._xscale = backCloud._yscale = Math.random() * 75 + 35;
   backCloud._alpha = 20;
   if(Math.random() < 0.5)
   {
      backCloud._xscale *= -1;
   }
   backCloud.onEnterFrame = function()
   {
      this._rotation -= turn;
      this._y += speed * 0.75;
      if(this._y > 680)
      {
         this.removeMovieClip();
      }
   };
}
function attachOrb1()
{
   i = 1;
   while(i <= 1)
   {
      cloudCount++;
      orb = attachMovie("Orb","orb" + cloudCount,cloudCount);
      orb._x = char1._x;
      orb._y = char1._y - 50;
      orb._xscale = orb._yscale = 0;
      orb.num = i;
      orb.wait = 0;
      orb.velX = 0;
      orb.velY = 0;
      orb.baseX = orb._x;
      orb.baseY = orb._y;
      orb.radians = 0;
      orb.radius = 0;
      orb.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 20)
         {
            this.baseY += 5;
            if(this.num == 1)
            {
               this.radians += 0.1;
            }
            else
            {
               this.radians -= 0.1;
            }
            if(this.radius < 200)
            {
               this.radius += 10;
            }
            this._x = this.baseX + this.radius * Math.cos(this.radians);
            this._y = this.baseY + this.radius * Math.sin(this.radians);
            if(this._y > 400)
            {
               this.removeMovieClip();
            }
         }
         else
         {
            this._xscale = this._yscale += (100 - this._xscale) / 4;
            if(this.num == 1)
            {
               this.velX = (char._x - this._x) / 8;
            }
            else
            {
               this.velX = (char1._x + 100 - this._x) / 8;
            }
            this._x += this.velX;
            this._y += this.velY;
            this.baseX = this._x;
            this.baseY = this._y;
         }
         if(this.hit.hitTest(char.hit) && !caught)
         {
            explode(this._x,this._y);
            hitWait = 10;
            char.avatar.gotoAndPlay("soar");
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function attachOrb2()
{
   i = 1;
   while(i <= 4)
   {
      cloudCount++;
      orb = attachMovie("Orb","orb" + cloudCount,cloudCount);
      orb._x = char1._x;
      orb._y = char1._y - 50;
      orb._xscale = orb._yscale = 0;
      orb.num = i;
      orb.wait = 0;
      orb.velX = 0;
      orb.velY = 0;
      orb.onEnterFrame = function()
      {
         this.wait++;
         this._x += this.velX;
         this._y += this.velY;
         if(this.wait > 20)
         {
            this.velY += 1;
            if(!this.shot)
            {
               this.shot = true;
               this.velX = Math.random() * 16 - 8;
            }
            if(this._y > 400)
            {
               this.removeMovieClip();
            }
         }
         else
         {
            this._xscale = this._yscale += (100 - this._xscale) / 4;
            this.velX = ((this.num - 2.5) * 100 - this._x) / 8;
         }
         if(this.hit.hitTest(char.hit) && !caught)
         {
            explode(this._x,this._y);
            hitWait = 10;
            char.avatar.gotoAndPlay("soar");
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function attachOrb3()
{
   i = 1;
   while(i <= 4)
   {
      cloudCount++;
      orb = attachMovie("Orb","orb" + cloudCount,cloudCount);
      orb._x = char1._x;
      orb._y = char1._y - 50;
      orb._xscale = orb._yscale = 0;
      orb.num = i;
      orb.wait = 0;
      orb.maxWait = i * 12;
      orb.velX = 0;
      orb.velY = 0;
      orb.onEnterFrame = function()
      {
         this.wait++;
         this._x += this.velX;
         this._y += this.velY;
         if(this.wait > 15 + this.maxWait)
         {
            this.velY += 1.5;
            if(!this.shot)
            {
               this.shot = true;
               this.velX = (char._x - this._x) / 20;
            }
            if(this._y > 400)
            {
               this.removeMovieClip();
            }
         }
         else
         {
            this._xscale = this._yscale += (100 - this._xscale) / 4;
            if(this.num == 1)
            {
               this.velX = (char1._x - 50 - this._x) / 8;
               this.velY = (-230 - this._y) / 8;
            }
            else if(this.num == 2)
            {
               this.velX = (char1._x + 50 - this._x) / 8;
               this.velY = (-230 - this._y) / 8;
            }
            if(this.num == 3)
            {
               this.velX = (char1._x - 50 - this._x) / 8;
               this.velY = (-280 - this._y) / 8;
            }
            else if(this.num == 4)
            {
               this.velX = (char1._x + 50 - this._x) / 8;
               this.velY = (-280 - this._y) / 8;
            }
         }
         if(this.hit.hitTest(char.hit) && !caught)
         {
            explode(this._x,this._y);
            hitWait = 10;
            char.avatar.gotoAndPlay("soar");
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function explode(posX, posY)
{
   showSound("whack",char._x,char._y - 100);
   i = 1;
   while(i <= 5)
   {
      puffCount++;
      puff = attachMovie("GreenDot","puff" + puffCount,puffCount);
      puff._x = posX;
      puff._y = posY;
      puff._xscale = puff._yscale = Math.random() * 50 + 50;
      puff._rotation = Math.random() * 360;
      puff.velX = Math.random() * 20 - 10;
      puff.velY = Math.random() * 20 - 10;
      puff.onEnterFrame = function()
      {
         this.velX *= 0.95;
         this.velY *= 0.95;
         this._x += this.velX;
         this._y += this.velY;
         this._xscale = this._yscale -= 5;
         if(this._xscale <= 0)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
   if(hitWait == 0)
   {
      numHits++;
   }
   if(numHits == 5)
   {
      _parent.btnClose._visible = false;
      delete bg.onRollOver;
      delete pointer.onEnterFrame;
      _root.pointer._visible = true;
      pointer._visible = false;
      _root.takeClick._visible = true;
      exitHit._visible = false;
      caught = true;
      char.soarWait = 0;
      cameraRot = this._rotation;
      char.avatar.gotoAndPlay("hurt");
      char.onEnterFrame = function()
      {
         this.soarWait++;
         this.velX += cameraRot / 100;
         this.velY += 1.5;
         this._x += this.velX;
         this._y += this.velY;
         if(this.soarWait > 40)
         {
            _root.camera.scene.char.avatar.gotoAndPlay("hurt");
            _root.takeClick._visible = false;
            _root.unPauseGame();
            this._parent._parent.removeMovieClip();
         }
      };
   }
}
function makePuff()
{
   showSound("poof",char._x,char._y - 100);
   i = 1;
   while(i <= 7)
   {
      puffCount++;
      puff = attachMovie("Puff","puff" + puffCount,puffCount);
      puff._x = char._x + char.velX * 2;
      puff._y = char._y - 100;
      puff._xscale = puff._yscale = Math.random() * 100 + 150;
      puff._rotation = Math.random() * 360;
      puff._alpha = Math.random() * 20 + 40;
      puff.velX = Math.random() * 8 - 4;
      puff.velY = Math.random() * 8 - 4;
      puff.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         this._xscale = this._yscale -= 5;
         this._alpha -= 1;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function showSound(frameName, posX, posY)
{
   sayDepth++;
   snd = this.attachMovie("SoundBubble","snd" + sayDepth,sayDepth);
   snd.gotoAndStop(frameName);
   snd._x = posX;
   snd._y = posY;
   snd._xscale = snd._yscale = 0;
   snd.scaleSpeed = 25;
   snd.scaleAccel = 0;
   snd.wait = 0;
   snd._rotation = - this._rotation;
   snd.onEnterFrame = function()
   {
      this._rotation -= turn;
      this._x = this.startX + camera._x;
      this._y = this.startY + camera._y;
      this.wait++;
      if(this.wait > 31)
      {
         this._xscale = this._yscale += (- this._xscale) / 4;
         if(this._xscale < 25)
         {
            this.removeMovieClip();
         }
      }
      else
      {
         this.scaleAccel = (100 - this._xscale) / 5;
         this.scaleSpeed += this.scaleAccel;
         this.scaleSpeed *= 0.8;
         this._xscale = this._yscale += this.scaleSpeed;
      }
   };
}
stop();
bg.onRollOver = function()
{
   _root.pointer._visible = false;
   pointer._visible = true;
};
delete char1.onRollOver;
delete char1.onRelease;
delete char1.onPress;
char._x = char1._x = 0;
char.avatar.gotoAndPlay("soar");
char1.avatar.gotoAndPlay("soar");
baseBlurY = 30;
var trail = new flash.filters.DropShadowFilter(baseBlurY,90,3647184,0.5,0,baseBlurY,1,1);
var glow = new flash.filters.GlowFilter(6750003,0,20,20,2,1);
char1.filters = null;
char.velX = char1.velX = 0;
char.velY = char1.velY = 0;
char.accelX = char1.accelX = 0;
char.targetX = char1.targetX = 0;
char.targetY = char._y;
char1.targetY = char1._y;
maxY = 200;
char.damp = 0.8;
char1.damp = 0.6;
cloudCount = 50000;
puffCount = 0;
speed = 20;
hitWait = 0;
cloudWait = 0;
turn = 0;
turnWait = 0;
turnTarget = 0;
orbWait = -60;
orbStage = 0;
maxOrbWait = 120;
numHits = 0;
_root.pointer._visible = false;
pointer.onEnterFrame = function()
{
   this._x = _xmouse;
   this._y = _ymouse;
   this.delX = this._x - char._x;
   this.delY = this._y - char._y;
   this.angle = Math.atan((this.delY + 50) / this.delX) * 180 / 3.141592653589793;
   this.distance = Math.sqrt(this.delX * this.delX + (this.delY + 65) * (this.delY + 65));
   if(this.delX >= 0)
   {
      this.angle += 180;
   }
   this._rotation = this.angle;
   this.base._xscale = this.distance;
};
onEnterFrame = function()
{
   if(caught)
   {
      turn = 0;
   }
   else
   {
      turnWait++;
      if(turnWait > 124)
      {
         turnWait = 0;
         turnTarget = 2 * Math.round(Math.random()) - 1;
      }
      turn += (turnTarget - turn) / 8;
      if(char._y < char1._y + 120)
      {
         maxOrbWait = 100000;
         char1.filters = null;
      }
      else if(char._y < 80)
      {
         maxOrbWait = 80;
      }
      else
      {
         maxOrbWait = 120;
      }
      orbWait++;
      if(orbWait > maxOrbWait)
      {
         char1.filters = null;
         char1.avatar.gotoAndPlay("soar");
         glow.alpha = 0;
         orbWait = 0;
         orbStage = Math.ceil(Math.random() * 3);
         switch(orbStage)
         {
            case 1:
               attachOrb1();
               break;
            case 2:
               attachOrb2();
               break;
            case 3:
               attachOrb3();
         }
      }
      else if(orbWait > maxOrbWait - 20)
      {
         glow.alpha += 0.1;
         char1.filters = [glow];
      }
      else if(orbWait == maxOrbWait - 20)
      {
         char1.avatar.gotoAndPlay("soardown");
      }
   }
   this._rotation += turn;
   if(this._rotation < -90)
   {
      this._rotation = -90;
      turn = 0;
   }
   else if(this._rotation > 90)
   {
      this._rotation = 90;
      turn = 0;
   }
   char.targetX = _xmouse;
   char.targetY = _ymouse + 100;
   if(char.targetY < maxY)
   {
      char.targetY = maxY;
   }
   cloudWait++;
   if(cloudWait > 20)
   {
      cloudWait = 0;
      attachCloud();
      attachBackCloud();
   }
   if(hitWait > 0)
   {
      hitWait--;
      maxY += 8;
   }
   else
   {
      maxY -= 0.3;
   }
   if(maxY > 320)
   {
      maxY = 320;
   }
   if(char1.targetY < -130)
   {
      char1.targetY += 1;
   }
   if(char._y < char1._y && !caught)
   {
      char.velY = 0;
   }
   var _loc0_;
   if(char.hit.hitTest(char1.avatar.hit) && !caught)
   {
      _parent.btnClose._visible = false;
      delete bg.onRollOver;
      delete pointer.onEnterFrame;
      _root.pointer._visible = true;
      pointer._visible = false;
      _root.takeClick._visible = true;
      exitHit._visible = false;
      caught = true;
      char1.avatar.gotoAndPlay("falling");
      char.soarWait = 0;
      cameraRot = this._rotation;
      char1.onEnterFrame = function()
      {
         this.velX += cameraRot / 100;
         this.velY += 1.5;
         if(this.velY > speed)
         {
         }
         this._x += this.velX;
         this._y += this.velY;
      };
      char.onEnterFrame = function()
      {
         this.soarWait++;
         if(this.soarWait == 10)
         {
            this.avatar.gotoAndPlay("soardown");
         }
         this.avatar._rotation += (- cameraRot - this.avatar._rotation) / 20;
         this.velX += cameraRot / 100;
         this.velY += 1.3;
         if(this.velY > speed)
         {
         }
         this._x += this.velX;
         this._y += this.velY;
         if(this.soarWait > 60)
         {
            delete _root.camera.scene.checkPan.onEnterFrame;
            _root.camera.scene.char1._visible = true;
            _root.takeClick._visible = true;
            _root.camera.scene.char.targetHor = true;
            _root.camera.scene.char.targetVer = true;
            _root.camera.scene.char.tracking = true;
            _root.camera.scene.useTargetControl = true;
            _root.camera.scene.char.targetPlayer = _root.camera.scene.char1;
            _root.camera.scene.char1.targeted = true;
            _root.camera.scene.resetStatues();
            _root.unPauseGame();
            this._parent._parent.removeMovieClip();
         }
      };
      starBurst._x = char1._x;
      starBurst._y = char1._y - 20;
      var _temp_3 = starBurst;
      starBurst._yscale = _loc0_ = 0;
      _temp_3._xscale = _loc0_;
      starBurst._alpha = 100;
      starBurst.onEnterFrame = function()
      {
         this._xscale = this._yscale += 8;
         this._alpha -= 5;
         this._rotation += 5;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
         }
      };
   }
};
char.onEnterFrame = char1.onEnterFrame = function()
{
   this.avatar.pack._rotation = Math.random() * 8 - 4;
   this.accelX = (this.targetX - this._x) / 30;
   this.accelY = (this.targetY - this._y) / 30;
   this.velX += this.accelX;
   this.velY += this.accelY;
   this.velX *= this.damp;
   this.velY *= this.damp;
   if(this._parent._rotation < 0)
   {
      this.avatar._xscale = 36;
   }
   else
   {
      this.avatar._xscale = -36;
   }
   this._x += this.velX;
   this._y += this.velY;
   if(this._y > 320)
   {
      this._y = 320;
   }
   this._rotation = this.velX;
   puffCount++;
   puff = attachMovie("Puff","puff" + puffCount,puffCount);
   puff._x = this._x + Math.random() * 20 - 10;
   puff._y = this._y - Math.random() * 50 - 25;
   puff._xscale = puff._yscale = Math.random() * 50 + 80;
   puff._rotation = Math.random() * 360;
   puff._alpha = Math.random() * 20 + 20;
   puff.onEnterFrame = function()
   {
      this._y += speed;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
};
