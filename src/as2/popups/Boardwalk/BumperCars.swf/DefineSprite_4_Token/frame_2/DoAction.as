if(spinning)
{
   spinningToken.t = 0;
   spinningToken.onEnterFrame = function()
   {
      this.t += 0.3;
      this._xscale = 100 * Math.sin(this.t);
      this._rotation += 3;
   };
}
