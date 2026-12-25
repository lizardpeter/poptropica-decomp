resetFace();
head.eyes.gotoAndStop("closed");
head.mouth.gotoAndPlay("ooh");
Z.onEnterFrame = function()
{
   if(Math.random() < 0.2)
   {
      z = this.duplicateMovieClip("z" + getNextHighestDepth(),getNextHighestDepth());
      z._alpha = 100;
      z.vx = (- Math.random()) * 5 - 5;
      z.vy = 0;
      z._xscale = z._yscale = 0;
      z.onEnterFrame = function()
      {
         this.vy -= 1;
         this._x += this.vx;
         this._y += this.vy;
         this._xscale = this._yscale += 10;
         this._alpha -= 5;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
      };
   }
};
