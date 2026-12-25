count = 0;
accelY = -0.2;
spread = this._width;
limit = 0;
this._xscale = 100;
this._yscale = 100;
hit._visible = false;
onEnterFrame = function()
{
   chance = _parent._parent.heatGlow._alpha / 100;
   if(Math.random() < chance)
   {
      count++;
      dot = attachMovie("Bubble", "dot" + count, count);
      dot._x = Math.random() * spread - spread / 2;
      dot.velY = 0;
      dot._alpha = Math.random() * 10 + 10;
      dot._xscale = dot._yscale = Math.random() * 60 + 20;
      dot.onEnterFrame = function()
      {
         this.velY += accelY;
         this._y += this.velY;
         if(this._y < limit)
         {
            this.removeMovieClip();
         }
      };
   }
};
