class Tumbleweed extends MovieClip
{
   var falling;
   var onEnterFrame;
   var plat;
   var radius;
   var vx;
   var vy;
   function Tumbleweed()
   {
      super();
      this.falling = true;
      this.radius = this._width / 2;
   }
   function doStart(p)
   {
      this.plat = p;
      this.gotoAndStop(Math.floor(2 * Math.random()) + 1);
      this.onEnterFrame = this.update;
   }
   function update()
   {
      this._x += this.vx;
      this._y += this.vy;
      this._rotation += 57.29577951308232 * this.vx / this.radius;
      if(this._x < - this.radius)
      {
         this.removeMovieClip();
      }
      if(this.falling)
      {
         this.vy = 0.98 * (this.vy + 1.5);
         if(this.vy > 0)
         {
            if(this.testPlat(this.plat))
            {
               if(Math.abs(this.vy) < 1)
               {
                  this.vy = 0;
                  this.falling = false;
               }
            }
         }
      }
      else if(this.testPlat(this.plat) == false)
      {
         this.falling = true;
      }
   }
   function testPlat(p)
   {
      if(Math.abs(this._x - p._x) > p._width / 2)
      {
         return false;
      }
      if(this._y + this.radius >= p._y)
      {
         this.vy *= -0.8;
         this._y = p._y - this.radius;
         return true;
      }
      return false;
   }
}
