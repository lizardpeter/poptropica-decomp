function shake(amount)
{
   shaking = true;
   canShake = true;
   shakeAmount = amount;
}
function explode(posX, posY)
{
   e = 1;
   while(e <= 15)
   {
      starCount++;
      dot = attachMovie("Star","star" + starCount,starCount);
      dot._x = posX + Math.random() * 6 - 3;
      dot._y = posY + Math.random() * 6 - 3;
      dot.velX = (dot._x - posX) * 4;
      dot.velY = (dot._y - posY) * 4;
      dot.onEnterFrame = function()
      {
         this.velX *= 0.9;
         this.velY *= 0.9;
         this._x += this.velX;
         this._y += this.velY;
         this._alpha -= 5;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
      e++;
   }
}
stop();
velX = 0;
velY = 6;
flameCount = 0;
astCount = 600000;
starCount = 300000;
rightLimit = 414;
leftLimit = 0;
downLimit = 280;
wait = 0;
maxWait = 124;
numHits = 0;
startY = rabbot._y;
rabbot.swapDepths(500000);
onEnterFrame = function()
{
   if(shaking)
   {
      if(canShake)
      {
         rabbot._y = startY + shakeAmount;
         shakeAmount -= 0.5;
         canShake = false;
      }
      else
      {
         rabbot._y = startY;
         canShake = true;
         if(shakeAmount <= 0)
         {
            shaking = false;
         }
      }
   }
   rabbot._x += velX;
   rabbot._rotation = velX / 3;
   if(rabbot._x < leftLimit + 20)
   {
      rabbot._x = leftLimit + 20;
   }
   else if(rabbot._x > rightLimit - 20)
   {
      rabbot._x = rightLimit - 20;
   }
   flameCount++;
   flame = attachMovie("Flame","flame" + flameCount,flameCount);
   flame._x = rabbot._x + Math.random() * 30 - 15;
   flame._y = rabbot._y + 2;
   flame.baseX = rabbot._x;
   flame.onEnterFrame = function()
   {
      this._x += (this.baseX - this._x) / 8;
      this._y += velY;
      if(this._y > downLimit + 10)
      {
         this.removeMovieClip();
      }
   };
   if(!_parent.drHare.talking)
   {
      wait++;
   }
   if(wait > maxWait)
   {
      wait = 0;
      astCount++;
      ast = attachMovie("Asteroid","ast" + astCount,astCount);
      ast._x = Math.random() * rightLimit;
      ast._y = -40;
      ast.onEnterFrame = function()
      {
         this._y += velY;
         if(this._y > downLimit + 40)
         {
            this.removeMovieClip();
         }
         if(this.hit.hitTest(rabbot.hit) && !gameOver)
         {
            explode(this._x,this._y,3);
            this.removeMovieClip();
            numHits++;
            switch(numHits)
            {
               case 1:
                  _parent.drHare.showSay(93,"You fool! Watch\nwhere you’re going!");
                  shake(3);
                  break;
               case 2:
                  _parent.drHare.showSay(77.5,"What are you doing!?\nYou\'ll destroy my Rabbot!");
                  shake(4);
                  break;
               case 3:
                  _parent.drHare.showSay(62,"You’ll pay for this!!!");
                  shake(4);
                  break;
               case 4:
                  _parent.drHare.showSay(31,"Aaaaaaaah!!!");
                  _parent.takeClick.onRollOver = function()
                  {
                     _root.pointer.gotoAndStop("loading");
                  };
                  gameOver = true;
                  shake(8);
                  onEnterFrame = function()
                  {
                     velY *= 0.9;
                     if(canShake)
                     {
                        rabbot._y = startY + shakeAmount;
                        shakeAmount -= 0.2;
                        canShake = false;
                     }
                     else
                     {
                        rabbot._y = startY;
                        canShake = true;
                        if(shakeAmount <= 0)
                        {
                           explode(rabbot._x,rabbot._y - 10);
                           explode(rabbot._x,rabbot._y - 30);
                           explode(rabbot._x,rabbot._y - 50);
                           rabbot._visible = false;
                           pxHare._x = rabbot._x;
                           pxHare._y = rabbot._y - 40;
                           onEnterFrame = function()
                           {
                              pxHare._rotation += 2;
                              pxHare._y -= 2;
                              if(pxHare._y < -50)
                              {
                                 _root.unPauseGame();
                                 _root.popupBack._visible = false;
                                 _root.camera.scene.destroyRabbot();
                                 _parent.removeMovieClip();
                              }
                           };
                        }
                     }
                  };
               default:
                  return;
            }
         }
      };
   }
   starCount++;
   star = attachMovie("Star","star" + starCount,starCount);
   star._x = Math.random() * rightLimit;
   star._y = -4;
   star._alpha = Math.random() * 20 + 5;
   star.onEnterFrame = function()
   {
      this._y += velY;
      if(this._y > downLimit + 4)
      {
         this.removeMovieClip();
      }
   };
};
