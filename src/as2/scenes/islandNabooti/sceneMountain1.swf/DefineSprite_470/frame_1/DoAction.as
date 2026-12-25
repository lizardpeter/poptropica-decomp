t = 0;
speed = 0.1;
count = 0;
onEnterFrame = function()
{
   t += speed;
   if(Math.random() < 0.3)
   {
      speed = Math.random() * 0.2 + 0.1;
   }
   this._xscale = 2 * Math.sin(t) + 99;
   if(Math.random() < 0.5)
   {
      count++;
      foam = Foam.duplicateMovieClip("foam" + count, count);
      foam._x = Math.random() * 120 - 60;
      foam._y = 186 + Math.random() * 4;
      foam._alpha = 50;
      foam._rotation = Math.random() * 360;
      foam._xscale = foam._yscale = 0;
      foam.onEnterFrame = function()
      {
         if(this._alpha > 0)
         {
            this._xscale = this._yscale += 20;
            this._alpha -= 0.5;
         }
         else
         {
            this.removeMovieClip();
         }
      };
   }
};
