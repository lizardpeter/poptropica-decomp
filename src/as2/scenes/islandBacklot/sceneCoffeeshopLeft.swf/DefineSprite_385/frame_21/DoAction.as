fadeSpeed = 2;
floatUpSpeed = 3;
smoke_mc.onEnterFrame = function()
{
   d = this.getNextHighestDepth();
   aPuff = this.attachMovie("aPuff", "aPuff" + d, d);
   aPuff._xscale = aPuff._yscale = 30;
   aPuff._x = Math.random() * 20;
   aPuff._alpha = 70 + Math.random() * 30;
   aPuff.gotoAndPlay(Math.round(Math.random() * 20));
   aPuff.onEnterFrame = function()
   {
      this._xscale = this._yscale += Math.random() * 2;
      this._alpha -= fadeSpeed;
      this._y -= floatUpSpeed;
      this._x = this._x - Math.floor(Math.random() * 2 - 1) - Math.random() * 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
};
