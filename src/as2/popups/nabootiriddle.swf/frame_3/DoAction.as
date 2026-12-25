function moveBasket()
{
   speed = (_xmouse - this._x) / 4;
   if(this._x < leftLimit && speed < 0)
   {
      speed = 0;
   }
   else if(this._x > rightLimit && speed > 0)
   {
      speed = 0;
   }
   this._x += speed;
   wheel1._rotation -= speed;
   wheel2._rotation -= speed;
   this._y = this.startY + (rightLimit - this._x) / 30 - Math.abs(this._x - midX) / 30;
   this._rotation += (-speed - this._rotation) / 6;
   if(thing1.side == thing2.side && thing1._visible && thing2._visible)
   {
      if(thing1.side == "right" && this._x < rightPass || thing1.side == "left" && this._x > leftPass)
      {
         endGame("feed", "chicken");
      }
   }
   else if(thing2.side == thing3.side && thing2._visible && thing3._visible)
   {
      if(thing2.side == "right" && this._x < rightPass || thing2.side == "left" && this._x > leftPass)
      {
         endGame("chicken", "fox");
      }
   }
}
function grab(clip)
{
   clip.pickUp();
   clip._visible = true;
   clip.onMouseUp = function()
   {
      drop(this);
   };
   clip._x = _xmouse;
   clip._y = _ymouse;
   if(clip._x < 320)
   {
      clip.side = "left";
   }
   else
   {
      clip.side = "right";
   }
   clip.onEnterFrame = function()
   {
      if(this._x > rightPass && this.side == "right" || this._x < leftPass && this.side == "left")
      {
         this._x = _xmouse;
         this._y = _ymouse;
      }
      else
      {
         drop(this);
      }
   };
}
function drop(clip)
{
   clip.putDown();
   delete clip.onMouseUp;
   if(clip.hitTest(basket.hit) && basket._currentframe == 1)
   {
      delete clip.onEnterFrame;
      basket.gotoAndStop(clip.num + 1);
      clip._visible = false;
      basket.thing.onRollOver = _root.useArrow;
      basket.thing.onPress = function()
      {
         if(basket._x < leftPass || basket._x > rightPass)
         {
            grab(this._parent._parent["thing" + clip.num]);
            basket.gotoAndStop(1);
         }
      };
   }
   else
   {
      clip.onEnterFrame = moveThing;
   }
   if(thing1.side == "left" && thing2.side == "left" && thing3.side == "left")
   {
      winGame();
   }
}
function moveThing()
{
   this._x += (this[this.side + "X"] - this._x) / 4;
   this._y += (this[this.side + "Y"] - this._y) / 4;
}
function endGame(firstThing, secondThing)
{
   delete basket.onEnterFrame;
   infoBox._alpha = 0;
   infoBox.fldInfo.text = "You left the " + firstThing + " alone with the " + secondThing + "!\n\nWant to try again?";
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
   if(firstThing == "feed")
   {
      showChomp(thing1._x, thing1._y, 3, "Seed");
   }
   else if(firstThing == "chicken")
   {
      showChomp(thing2._x, thing2._y, 3, "Feather");
   }
}
function winGame()
{
   infoBox.nextFrame();
   endGame();
   basket.char.avatar.head.mouth.gotoAndStop("talk");
}
function closeGame()
{
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
function showChomp(posX, posY, shakeAmount, particle) /*: 4 3 2 0 0 */
{
   chomp._visible = true;
   chomp._x = generator._x = posX;
   chomp._y = generator._y = posY;
   chomp._xscale = chomp._yscale = 0;
   chomp.scaleSpeed = 25;
   chomp.scaleAccel = 0;
   chomp.wait = 0;
   if(shakeAmount > 0)
   {
      chomp.shakeAmount = shakeAmount;
      chomp.shake = true;
      chomp.t = 0;
   }
   chomp.onEnterFrame = function()
   {
      this.wait++;
      this.scaleAccel = (100 - this._xscale) / 5;
      this.scaleSpeed += this.scaleAccel;
      this.scaleSpeed *= 0.8;
      this._xscale = this._yscale += this.scaleSpeed;
      if(this.shake)
      {
         this.t += 0.8;
         this._rotation = this.shakeAmount * Math.sin(this.t);
      }
   };
   generator.particle = particle;
   generator.onEnterFrame = function()
   {
      p = this.attachMovie(this.particle, "p" + this.getNextHighestDepth(), this.getNextHighestDepth());
      p.velX = Math.random() * 10 - 5;
      p.velY = Math.random() * 10 - 8;
      p._xscale = p._yscale = Math.random() * 40 + 80;
      p._rotation = Math.random() * 360;
      p.onEnterFrame = function()
      {
         this.velY += 0.5;
         this._x += this.velX;
         this._y += this.velY;
         this._alpha -= 4;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   };
}
stop();
basket._visible = true;
leftLimit = 116;
rightLimit = 496;
leftPass = leftLimit + 50;
rightPass = rightLimit - 50;
midX = (leftLimit + rightLimit) / 2;
basket.startY = basket._y + 6;
infoBox._visible = false;
chomp._visible = false;
for(i = 1; i <= 3; i++)
{
   thing = this["thing" + i];
   thing.rightX = thing._x;
   thing.rightY = thing._y;
   thing.onRollOver = _root.useArrow;
   thing.onPress = function()
   {
      grab(this);
   };
   thing.side = "right";
}
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnClose.onRelease = function()
{
   closeGame();
};
btnClose.onRollOver = _root.useArrow;
basket.shape.onRollOver = _root.useArrow;
basket.shape.onPress = function()
{
   basket.onEnterFrame = moveBasket;
};
basket.shape.onRelease = basket.shape.onReleaseOutside = function()
{
   basket.onEnterFrame = function()
   {
      this._rotation += -this._rotation / 6;
   };
};
