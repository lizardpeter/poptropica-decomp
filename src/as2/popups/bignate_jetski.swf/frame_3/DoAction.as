function hitJet()
{
   if(!hitting && jet._x > 0)
   {
      showSound(jet._x, jet._y, 3);
   }
   jet.velX = -speed;
   hitting = true;
}
function splash(posX, posY) /*: 4 3 2 */
{
   dropCount++;
   drop = attachMovie("Drop", "drop" + dropCount, dropCount);
   drop._x = posX + Math.random() * 40 - 40;
   drop._y = posY + Math.random() * 20 - 20;
   drop._xscale = drop._yscale = Math.random() * 30 + 20;
   drop.velX = 0;
   drop.velY = Math.random() * 8 - 12;
   drop.onEnterFrame = function()
   {
      this.velY += 1.5;
      this._y += this.velY;
      this._x += this.velX - speed / 2;
      if(this._y > ground && this.velY > 0)
      {
         this.removeMovieClip();
      }
   };
}
function showSound(posX, posY, shakeAmount) /*: 4 3 2 0 */
{
   sayDepth++;
   snd = this.attachMovie("Whack", "snd" + sayDepth, sayDepth);
   snd.startX = posX;
   snd.startY = posY;
   snd._x = posX;
   snd._y = posY;
   snd._xscale = snd._yscale = 0;
   snd.scaleSpeed = 25;
   snd.scaleAccel = 0;
   snd.wait = 0;
   if(shakeAmount > 0)
   {
      snd.shakeAmount = shakeAmount;
      snd.shake = true;
      snd.t = 0;
   }
   snd.onEnterFrame = function()
   {
      this._x = this.startX + camera._x;
      this._y = this.startY + camera._y;
      this.wait++;
      if(this.wait > 31)
      {
         this._xscale = this._yscale += -this._xscale / 4;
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
         if(this.shake)
         {
            this.t += 0.8;
            this._rotation = this.shakeAmount * Math.sin(this.t);
         }
      }
   };
}
stop();
jet._visible = nate._visible = true;
infoBox._visible = false;
jet.init();
nate.init();
ground = 400;
dropCount = 23000;
speed = 0;
timeLeft = 6000;
wait = 0;
cloudDepth = 0;
obDepth = 4000;
hitWait = 0;
hitting = false;
sayDepth = 100000;
objWait = 0;
finishX = 512;
seagull.canDrop = true;
seagull.swapDepths(10000);
nate.swapDepths(20000);
jet.swapDepths(21000);
fg.swapDepths(22000);
infoBox.swapDepths(100000);
onEnterFrame = function()
{
   if(hitting)
   {
      hitWait += 1;
      if(hitWait > 50 || jet._x < 0)
      {
         hitting = false;
         hitWait = 0;
      }
   }
   if(_xmouse < jet._x - 50 && !hitting)
   {
      jet.accelX = -1;
   }
   else if(_xmouse > jet._x + 50 && !hitting)
   {
      jet.accelX = 1;
   }
   else
   {
      jet.accelX = 0;
   }
   nate.velX = 0;
   water.speed = (jet._x + 300) / 2000;
   speed = water.speed * 50;
   nate.velX = (15 - speed) / 2;
   seagull._x -= speed + 5;
   if(Math.abs(seagull._x - jet._x) < 400 && seagull.canDrop)
   {
      seagull.canDrop = false;
      cloudDepth++;
      egg = attachMovie("Egg", "egg" + cloudDepth, cloudDepth);
      egg._x = seagull._x;
      egg._y = seagull._y;
      egg.velY = 0;
      egg.onEnterFrame = function()
      {
         this._rotation -= 2;
         if(this.velY < 12)
         {
            this.velY += 1.5;
         }
         this._y += this.velY;
         this._x -= speed + 5;
         if(this._y > 480)
         {
            this.removeMovieClip();
         }
         if(this.hitTest(jet.jetski))
         {
            hitJet();
            this.removeMovieClip();
         }
      };
   }
   if(seagull._x < -2000)
   {
      seagull._x = 1000;
      seagull.canDrop = true;
   }
   if(Math.random() * 30 < 1)
   {
      cloudDepth++;
      cloud = clouds.attachMovie("Cloud", "cloud" + cloudDepth, cloudDepth);
      cloud._x = 900;
      cloud._y = Math.random() * 200;
      cloud._xscale = Math.random() * 100 + 50;
      cloud._yscale = cloud._xscale + Math.random() * 40 - 20;
      cloud.onEnterFrame = function()
      {
         this._x -= speed;
         if(this._x < -300)
         {
            this.removeMovieClip();
         }
      };
   }
   objWait += speed;
   if(objWait > 1500)
   {
      objWait = 0;
      obDepth++;
      ob = attachMovie("Obstacle", "ob" + obDepth, obDepth);
      ob._x = 800;
      ob._y = ground;
      ob.startY = ob._y;
      ob.t = 0;
      ob.gotoAndStop(Math.ceil(Math.random() * ob._totalframes));
      ob.onEnterFrame = function()
      {
         this.t -= 0.2;
         this._y = this.startY + 6 * Math.sin(this.t);
         this._rotation = -6 * Math.sin(this.t + 1);
         this._x -= speed;
         if(this._x < -200)
         {
            this.removeMovieClip();
         }
         if(this.hit.hitTest(jet.hit))
         {
            hitJet();
         }
         if(this.hit.hitTest(nate.hitJump) && nate._y > ground - 20)
         {
            nate.velY = -25;
         }
      };
   }
   pt1._x += speed / 50;
   pt2._x = pt1._x + (nate._x - jet._x) / 30;
   if(pt1._x >= finishX)
   {
      delete onEnterFrame;
      exiting = true;
      _root.camera.scene.char.exitRoom(bg);
   }
   else if(pt2._x >= finishX)
   {
      delete onEnterFrame;
      infoBox._alpha = 0;
      infoBox._visible = true;
      infoBox.onEnterFrame = function()
      {
         if(this._alpha < 100)
         {
            this._alpha += 10;
         }
         else
         {
            delete this.onEnterFrame;
         }
      };
   }
};
onMouseDown = function()
{
   if(jet._y > ground - 20)
   {
      jet.velY = -25;
   }
};
