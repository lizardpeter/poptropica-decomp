function activate()
{
   shine._alpha = 0;
   shine._xscale = shine._yscale = 20;
   shine.growing = true;
   shine.onEnterFrame = function()
   {
      if(this.growing)
      {
         this._alpha += 4;
         if(this._alpha >= 100)
         {
            this.growing = false;
         }
      }
      else
      {
         this._alpha -= 4;
         if(this._alpha <= 0)
         {
            delete this.onEnterFrame;
         }
      }
      this._xscale = this._yscale += 2;
      this._rotation += 10;
      overlay._alpha = this._alpha;
   };
}
