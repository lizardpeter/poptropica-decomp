function initSink()
{
   ship.by = ship._y;
   ship.br = ship._rotation;
   ship.t = 0;
   ship.onEnterFrame = function()
   {
      this.t += 0.2;
      this.by += -0.1;
      this.br += 0.3;
      this._y = this.by + 1 * Math.sin(this.t);
      this._rotation = this.br + 0.5 * Math.sin(this.t);
      if(this._rotation > 170)
      {
         if(!fadingOut)
         {
            fadingOut = true;
            fadeOut();
         }
      }
      if(floatSpeed < 0.2)
      {
         floatSpeed += 0.01;
      }
   };
}
