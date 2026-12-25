function addClod()
{
   count++;
   c = Clod.duplicateMovieClip("d" + count,count);
   c._x += Math.random() * 100;
   c._xscale = c._yscale = Math.random() * 50 + 50;
   c._rotation = Math.random() * 360;
   c.vx = Math.random() * 10 - 5;
   c.vy = (- Math.random()) * 5 - 10;
   c.onEnterFrame = function()
   {
      this.vy += 1.5;
      this._x += this.vx;
      this._y += this.vy;
      if(this._y > 0)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   };
}
count = 0;
onEnterFrame = function()
{
   if(Math.random() < 0.5)
   {
      addClod();
   }
};
