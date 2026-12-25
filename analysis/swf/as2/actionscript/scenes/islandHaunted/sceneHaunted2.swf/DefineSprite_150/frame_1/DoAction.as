function init()
{
   count = 0;
   onEnterFrame = function()
   {
      count++;
      s = Steam.duplicateMovieClip("s" + count,count);
      s._alpha = Math.random() * 20 + 40;
      s.vx = Math.random() * 2 - 1;
      s.vy = (- Math.random()) * 4 - 10;
      s._x += Math.random() * 4 - 2;
      s._y += Math.random() * 4 - 2;
      s._rotation = Math.random() * 360;
      s.onEnterFrame = function()
      {
         this.vx *= 0.98;
         this.vy *= 0.98;
         this._x += this.vx;
         this._y += this.vy;
         this._xscale = this._yscale += 6;
         this._alpha -= 2;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
      };
   };
}
