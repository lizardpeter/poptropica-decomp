class Spark extends MovieClip
{
   var xSpeed;
   var ySpeed;
   var initialized = false;
   var speed = -5;
   var rotated = 0;
   function Spark()
   {
      super();
   }
   function init(xspeed, yspeed, rot)
   {
      this.xSpeed = xspeed;
      this.ySpeed = yspeed;
      this.rotated = rot;
      this.initialized = true;
   }
   function onEnterFrame()
   {
      if(this.initialized)
      {
         if(this.rotated == 0)
         {
            if(this._xscale > 0)
            {
               this.speed += this.ySpeed;
               this._x += this.xSpeed;
               this._y += this.speed;
               this._xscale -= 3;
               this._yscale -= 3;
            }
            else
            {
               this.removeMovieClip();
            }
         }
         else if(this.rotated == -90)
         {
            if(this._xscale > 0)
            {
               this.speed += this.ySpeed;
               this._y += this.xSpeed;
               this._x -= this.speed;
               this._xscale -= 3;
               this._yscale -= 3;
            }
            else
            {
               this.removeMovieClip();
            }
         }
         else if(this.rotated == 180)
         {
            if(this._xscale > 0)
            {
               this.speed += this.ySpeed;
               this._x += this.xSpeed;
               this._y += this.speed;
               this._xscale -= 3;
               this._yscale -= 3;
            }
            else
            {
               this.removeMovieClip();
            }
         }
      }
   }
}
