class Spring extends MovieClip
{
   var by;
   var onEnterFrame;
   var vy;
   var k = 0.2;
   var damp = 0.94;
   function Spring()
   {
      super();
      this.by = this._y;
      this.vy = 0;
   }
   function run()
   {
      var _loc2_ = this.k * (this.by - this._y);
      this.vy = this.damp * (this.vy + _loc2_);
      this._y += this.vy;
      if(Math.abs(this.vy) < 0.1 && Math.abs(_loc2_) < 0.1)
      {
         delete this.onEnterFrame;
         this._y = this.by;
         this.vy = 0;
      }
   }
   function pull(dy)
   {
      this._y = dy;
      this.onEnterFrame = this.run;
   }
   function impulse(fy)
   {
      this.vy += fy;
      this.onEnterFrame = this.run;
   }
}
