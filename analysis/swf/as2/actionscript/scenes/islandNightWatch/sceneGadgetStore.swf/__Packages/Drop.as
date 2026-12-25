class Drop extends MovieClip
{
   var startY;
   var targetY;
   var xSpeed;
   var ySpeed;
   var initialized = false;
   function Drop()
   {
      super();
   }
   function init(xspeed, yspeed)
   {
      this.xSpeed = xspeed;
      this.ySpeed = yspeed;
      this.startY = this._y;
      this.targetY = Math.random() * 30 + 270;
      this.initialized = true;
   }
   function onEnterFrame()
   {
      if(this.initialized)
      {
         if(this._y - this.startY < this.targetY)
         {
            this._x += this.xSpeed;
            this._y += this.ySpeed;
            this.ySpeed += 0.5;
         }
         else
         {
            this.removeMovieClip();
         }
      }
   }
}
