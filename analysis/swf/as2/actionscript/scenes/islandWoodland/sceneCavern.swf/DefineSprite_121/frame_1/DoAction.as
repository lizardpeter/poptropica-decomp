this.vy = -0.6;
this.base = this._y;
this.onEnterFrame = function()
{
   this._y += this.vy;
   this.vy += 0.003 * (this.base - this._y);
   if(Math.abs(this.vy) > 0.6)
   {
      this.vy *= 0.7;
   }
};
stop();
