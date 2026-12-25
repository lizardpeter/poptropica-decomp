function checkJewels()
{
   if(hole1.jewel == j5 && hole2.jewel == j3 && hole3.jewel == j2 && hole4.jewel == j4 && hole5.jewel == j1)
   {
      totem.nextFrame();
      i = 1;
      while(i <= 5)
      {
         this["j" + i]._visible = false;
         i++;
      }
      createEmptyMovieClip("sparks",getNextHighestDepth());
      sparks.onEnterFrame = function()
      {
         spark = attachMovie("Spark","spark" + getNextHighestDepth(),getNextHighestDepth());
         spark._x = totem._x + Math.random() * 100 - 50;
         spark._y = totem._y;
         spark.velX = (spark._x - totem._x) / 3;
         spark.velY = Math.random() * 2 + 4;
         spark._xscale = spark._yscale = Math.random() * 100 + 50;
         spark.onEnterFrame = function()
         {
            this.velX *= 0.95;
            this.velY *= 0.95;
            this._x += this.velX;
            this._y += this.velY;
            this._alpha -= 5;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
      };
      totem.wait = 0;
      totem.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait == 80)
         {
            _parent.startTalk();
         }
         else if(this.wait > 260)
         {
            this.wait = 0;
            this.targetY = this._y - 40;
            this.velY = 0;
            this.accelY = 0;
            this.onEnterFrame = function()
            {
               this.wait++;
               if(this.wait < 90)
               {
                  this.accelY = (this.targetY - this._y) / 200;
                  this.velY *= 0.99;
               }
               else
               {
                  _parent.bubble.onEnterFrame = _parent.shrink;
                  this.accelY = -4;
               }
               this.velY += this.accelY;
               this._y += this.velY;
               if(this._y < -100)
               {
                  this.wait = 0;
                  this._visible = false;
                  delete sparks.onEnterFrame;
                  this.onEnterFrame = function()
                  {
                     this.wait++;
                     if(this.wait > 60)
                     {
                        _parent.nextFrame();
                     }
                  };
               }
            };
         }
      };
      _parent.btnClose._visible = false;
      _parent.clue._visible = false;
      _parent.takeClick._visible = true;
      onEnterFrame = function()
      {
         this._xscale = this._yscale += (38 - this._xscale) / 12;
         this._x += (200 - this._x) / 12;
         this._y += (- this._y) / 12;
      };
   }
   else if(hole1.jewel != null && hole2.jewel != null && hole3.jewel != null && hole4.jewel != null && hole5.jewel != null)
   {
      r = 1;
      while(r <= 7)
      {
         ring = this["ring" + r];
         ring._alpha = 0;
         ring.onEnterFrame = function()
         {
            if(this._alpha < 75)
            {
               this._alpha += 10;
            }
            else
            {
               this.onEnterFrame = function()
               {
                  if(this._alpha > 0)
                  {
                     this._alpha -= 5;
                  }
                  else
                  {
                     this._alpha = 0;
                     delete this.onEnterFrame;
                  }
               };
            }
         };
         r++;
      }
   }
}
rightLimit = 640;
downLimit = 1280;
this._y = - downLimit + 480;
dirt.swapDepths(100000);
depth = 0;
overlay.swapDepths(90000);
var bgBitmap = new flash.display.BitmapData(rightLimit,downLimit,false,4294967295);
bg.attachBitmap(bgBitmap,bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
bg.onRollOver = _root.useArrow;
onEnterFrame = function()
{
   delY = _parent._ymouse - 240;
   moveY = Math.round(delY * delY * delY * delY / 9000000);
   if(delY < 0)
   {
      moveY *= -1;
   }
   if(_parent._xmouse < 570)
   {
      this._y -= moveY / 8;
   }
   if(this._y > 0)
   {
      this._y = 0;
   }
   else if(this._y < - downLimit + 480)
   {
      this._y = - downLimit + 480;
   }
};
i = 1;
while(i <= 5)
{
   jewel = this["j" + i];
   jewel.gotoAndStop(i);
   i++;
}
