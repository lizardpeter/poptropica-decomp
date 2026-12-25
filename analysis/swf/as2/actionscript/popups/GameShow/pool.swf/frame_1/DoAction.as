function moveBall()
{
   ball._x += velX;
   ball._y += velY;
   ballShadow._x = ball._x;
   ballShadow._y = ball._y;
   speed = Math.sqrt(velX * velX + velY * velY);
   delBallX = ball._x - hole._x;
   delBallY = ball._y - hole._y;
   distanceBall = Math.sqrt(delBallX * delBallX + delBallY * delBallY);
   if(distanceBall < 5)
   {
      onEnterFrame = sinkBall;
   }
   if(distanceBall < 15)
   {
      velX += -1.5 * delBallX / Math.abs(delBallX);
      velY += -1.5 * delBallY / Math.abs(delBallY);
      damp = 0.6;
   }
   else if(speed < 0.1)
   {
      velX = 0;
      velY = 0;
      delete this.onEnterFrame;
      moving = false;
      bounces = 1;
      if(hitsLeft <= 0)
      {
         nextFrame();
      }
   }
   else if(speed < 5)
   {
      damp = highDamp + speed / 125;
   }
   else
   {
      damp = lowDamp;
   }
   velX *= damp;
   velY *= damp;
   if(ball._x < leftLimit + ball._width / 2)
   {
      velX = Math.abs(velX);
      bounce();
      table.play();
   }
   else if(ball._x > rightLimit - ball._width / 2)
   {
      velX = - Math.abs(velX);
      bounce();
      table.play();
   }
   if(ball._y < upLimit + ball._height / 2)
   {
      velY = Math.abs(velY);
      bounce();
      table.play();
   }
   else if(ball._y > downLimit - ball._height / 2)
   {
      velY = - Math.abs(velY);
      bounce();
      table.play();
   }
   if(bounceWait > 0)
   {
      bounceWait--;
   }
   i = 1;
   while(i <= numBumpers)
   {
      bumper = this["bumper" + i];
      collisionX = bumper._x - ball._x;
      collisionY = bumper._y - ball._y;
      distanceSquared = collisionX * collisionX + collisionY * collisionY;
      sumRadius = ball._height / 2 + bumper._height / 2;
      sumRadiusSquared = sumRadius * sumRadius;
      if(distanceSquared <= sumRadiusSquared)
      {
         collisionVectorLength = Math.sqrt(distanceSquared);
         if(collisionVectorLength == 0)
         {
            collisionVectorLength = 1;
         }
         collisionNormalX = collisionX / collisionVectorLength;
         collisionNormalY = collisionY / collisionVectorLength;
         Acvx = velX * collisionNormalX + velY * collisionNormalY;
         Acvy = velY * collisionNormalX - velX * collisionNormalY;
         if(Acvx >= 0)
         {
            Bcvx = 0;
            Bcvy = 0;
            m1 = 5;
            m2 = 100;
            mT = m1 + m2;
            Afvx = ((m1 - m2) * Acvx + (m2 + m2) * Bcvx) / mT;
            velX = Afvx * collisionNormalX - Acvy * collisionNormalY;
            velY = collisionNormalX * Acvy + Afvx * collisionNormalY;
            bounce();
            bumper.play();
         }
      }
      i++;
   }
}
function sinkBall()
{
   ball._x += (hole._x - ball._x) / 4;
   ball._y += (hole._y - ball._y) / 4;
   ballShadow._x = ball._x;
   ballShadow._y = ball._y;
   if(sinking == false)
   {
      sinking = true;
      showPoints((numBumpers + 1) * 10 + " x " + bounces);
      setScore(bounces * (numBumpers + 1) * 10);
   }
   if(ball._alpha > 0)
   {
      ball._alpha -= 20;
      ball._xscale = ball._yscale -= 5;
      i = 1;
      while(i <= numBumpers)
      {
         bumper = this["bumper" + i];
         bumper._alpha -= 25;
         i++;
      }
   }
   else
   {
      hole._xscale = hole._yscale += (- hole._xscale) / 4;
      if(hole._xscale < 1)
      {
         delete onEnterFrame;
         hole._x = Math.random() * (rightLimit - leftLimit - padding * 2) + leftLimit + padding;
         hole._y = Math.random() * (downLimit - upLimit - padding * 2) + upLimit + padding;
         ball._xscale = ball._yscale = 100;
         ball.gotoAndStop(Math.ceil(Math.random() * 4));
         onEnterFrame = resetHole;
      }
   }
   ballShadow._alpha = ball._alpha;
}
function resetHole()
{
   sinking = false;
   hole._xscale = hole._yscale += (100 - hole._xscale) / 4;
   if(ball._alpha < 100)
   {
      ball._alpha += 10;
   }
   else
   {
      ball._alpha = 100;
      hole._xscale = hole._yscale = 100;
      delete onEnterFrame;
      if(numBumpers < maxBumpers)
      {
         numBumpers++;
      }
      setHits();
      bounces = 1;
      i = 1;
      while(i <= numBumpers)
      {
         bumper = this.attachMovie("Bumper","bumper" + i,i);
         bumper.id = i;
         bumper.numPositionTries = 0;
         positionBumper(bumper);
         i++;
      }
      moving = false;
   }
   ballShadow._alpha = ball._alpha;
}
function hitEffect()
{
   numEffects = Math.ceil(Math.random() * 10 + 10);
   i = 1;
   while(i <= numEffects)
   {
      effect = this.attachMovie("Effect","effect" + i,i + effectsDepth);
      effect._x = ball._x;
      effect._y = ball._y;
      effect._xscale = effect._yscale = Math.random() * 50 + 25;
      effect.velX = (Math.random() * 1 - 0.5) * Math.abs(speed);
      effect.velY = (Math.random() * 1 - 0.5) * Math.abs(speed);
      effect._alpha = Math.random() * 20 + 50;
      effect.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         this._alpha -= 5;
         if(this._alpha < 0)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
}
function positionBumper(clip)
{
   clip.numPositionTries++;
   clip._x = Math.random() * (rightLimit - leftLimit - padding * 2) + leftLimit + padding;
   clip._y = Math.random() * (downLimit - upLimit - padding * 2) + upLimit + padding;
   clip._xscale = clip._yscale = Math.round(Math.random() * 100 + 75);
   if(clip.numPositionTries < 200)
   {
      if(clip.hitTest(hole) || clip.hitTest(ball))
      {
         positionBumper(clip);
         return undefined;
      }
      i = 1;
      while(i < clip.id)
      {
         bumperCheck = this["bumper" + i];
         if(clip.hitTest(bumperCheck))
         {
            positionBumper(clip);
            return undefined;
         }
         i++;
      }
   }
   clip._alpha = 0;
   clip.onEnterFrame = function()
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
function setHits()
{
   hitsLeft = Math.round(3 + numBumpers / 10);
   hitsFld.text = hitsLeft;
}
function setScore(amount)
{
   score += amount;
   sealed++;
   sealedFld.text = sealed;
}
function bounce()
{
   hitEffect();
   if(bounceWait == 0)
   {
      bounceWait = 4;
      pointsDepth++;
      bounces++;
      showPoints("x" + bounces);
   }
}
function showPoints(amount)
{
   points = this.attachMovie("Points","points" + pointsDepth,pointsDepth);
   points.pointsFld.text = amount;
   points._x = ball._x;
   points._y = ball._y;
   points._xscale = points._yscale = 0;
   points._alpha = 400;
   points.onEnterFrame = function()
   {
      if(this._xscale < 100)
      {
         this._xscale = this._yscale += (100 - this._xscale) / 4;
      }
      if(this._alpha > 0)
      {
         this._alpha -= 10;
      }
      else
      {
         this.removeMovieClip();
      }
   };
}
stop();
Mouse.hide();
lowDamp = 0.99;
highDamp = 0.95;
damp = lowDamp;
leftLimit = 132;
rightLimit = 513;
upLimit = 140;
downLimit = 355;
padding = 32;
moving = false;
sinking = false;
numBumpers = 0;
maxBumpers = 15;
hitsLeft = 0;
score = 0;
sealed = 0;
maxSealed = 10;
scoreCount = 0;
bounces = 1;
bounceWait = 0;
messageDown = true;
stickDepth = 1000000;
pointsDepth = 910000;
ballDepth = 900000;
effectsDepth = 100000;
stick.swapDepths(stickDepth);
ball.swapDepths(ballDepth);
setHits();
createEmptyMovieClip("scoreCounter",getNextHighestDepth());
scoreFld.text = score;
hole._x = Math.random() * (rightLimit - leftLimit - padding * 2) + leftLimit + padding;
hole._y = Math.random() * (downLimit - upLimit - padding * 2) + upLimit + padding;
ball._x = Math.random() * (rightLimit - leftLimit - padding * 2) + leftLimit + padding;
ball._y = Math.random() * (downLimit - upLimit - padding * 2) + upLimit + padding;
ballShadow._x = ball._x;
ballShadow._y = ball._y;
bgHit.onRollOver = function()
{
   _root.pointer._visible = false;
   stick._visible = true;
};
bgHit.onRollOut = function()
{
   _root.pointer._visible = true;
   stick._visible = false;
};
onMouseDown = function()
{
   if(moving == false && messageDown)
   {
      velX = (- ball._xmouse) / 5;
      velY = (- ball._ymouse) / 5;
      if(Math.abs(velX) > 20)
      {
         velX = 20 * (Math.abs(velX) / velX);
      }
      if(Math.abs(velY) > 20)
      {
         velY = 20 * (Math.abs(velY) / velY);
      }
      speed = Math.sqrt(velX * velX + velY * velY);
      onEnterFrame = moveBall;
      moving = true;
      stick.shape._x = - distance;
      stick.shape.onEnterFrame = function()
      {
         this._x += (- this._x) / 4;
         if(this._x > -1)
         {
            this._x = 0;
            delete this.onEnterFrame;
         }
      };
      hitEffect();
      hitsLeft--;
      hitsFld.text = hitsLeft;
   }
   else if(!messageDown)
   {
      message.gotoAndPlay("close");
   }
};
scoreCounter.onEnterFrame = function()
{
   if(scoreCount < score)
   {
      scoreCount += 10;
      scoreFld.text = scoreCount;
   }
};
stick.onEnterFrame = function()
{
   this._x = _xmouse;
   this._y = _ymouse;
   delX = this._x - ball._x;
   delY = this._y - ball._y;
   distance = Math.sqrt(delX * delX + delY * delY);
   radians = Math.atan(delY / delX);
   degrees = 180 * radians / 3.141592653589793;
   if(delX < 0)
   {
      degrees += 180;
   }
   this._rotation = degrees;
   this.logo._rotation = - this._rotation;
   if(moving)
   {
      if(this._alpha > 30)
      {
         this._alpha -= 10;
      }
   }
   else if(this._alpha < 100)
   {
      this._alpha += 10;
   }
};
