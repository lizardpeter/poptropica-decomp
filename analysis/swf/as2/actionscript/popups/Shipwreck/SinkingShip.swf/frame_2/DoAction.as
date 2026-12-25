function initSink()
{
   ship.by = ship._y;
   ship.br = ship._rotation;
   ship.t = 0;
   ship.wait = 0;
   ship.onEnterFrame = function()
   {
      this.t += 0.2;
      this.by += 0.2;
      this._y = this.by + 1 * Math.sin(this.t);
      this._rotation = this.br + 0.5 * Math.sin(this.t);
      if(this._y > 425)
      {
         if(!fadingOut)
         {
            fadingOut = true;
            fadeOut();
         }
      }
      if(floatSpeed < 0.3)
      {
         floatSpeed += 0.01;
      }
      this.wait = this.wait + 1;
      if(this.wait == 30)
      {
         makeExplosion(300,330);
      }
      if(this.wait == 50)
      {
         makeExplosion(280,360);
      }
      if(this.wait == 100)
      {
         makeExplosion(200,350);
      }
   };
}
