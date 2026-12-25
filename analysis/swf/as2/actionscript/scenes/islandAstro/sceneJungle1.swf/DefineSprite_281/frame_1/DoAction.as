var bitmapPixel = new flash.display.BitmapData(2,2,false,4294967295);
w = this._width;
h = this._height;
onEnterFrame = function()
{
   var _loc3_;
   if(!_parent.pausedGame && Math.random() < 0.2)
   {
      sparkle = _parent.createEmptyMovieClip("sparkle" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_ = new flash.display.BitmapData(2,2,false,4294967295);
      sparkle.attachBitmap(_loc3_,sparkle.getNextHighestDepth());
      sparkle._x = this._x + Math.random() * w - w / 2;
      sparkle._y = this._y + Math.random() * h - h / 2;
      sparkle.velX = Math.random() * 1 - 0.5;
      sparkle.velY = Math.random() * 2 + 1;
      sparkle._alpha = 0;
      sparkle.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         if(!this.fadeOut)
         {
            this._alpha += 1;
            if(this._alpha >= 100)
            {
               this.fadeOut = true;
            }
         }
         else
         {
            this._alpha -= 1;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         }
      };
   }
};
