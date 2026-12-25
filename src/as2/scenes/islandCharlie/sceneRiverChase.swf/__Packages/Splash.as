class Splash
{
   function Splash(mc, x, y) /*: 7 4 6 5 */
   {
      this.clip = mc;
      this.clip._x = x;
      this.clip._y = y;
      this.drops = [];
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < 6; _loc3_++)
      {
         _loc2_ = this.clip.attachMovie("ChocSplash", "d" + _loc3_, _loc3_);
         _loc2_._x = -16 + 32 * Math.random();
         _loc2_._y = 0;
         _loc2_.vx = _loc2_._x < 0 ? -2 - 4 * Math.random : 2 + 4 * Math.random();
         _loc2_.vy = -4 - 10 * Math.random();
         this.drops.push(_loc2_);
      }
      this.clip.onEnterFrame = mx.utils.Delegate.create(this, this.update);
   }
   function update()
   {
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < 6; _loc3_++)
      {
         _loc2_ = this.drops[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_.vy += 1.5;
         if(_loc2_._y > 10)
         {
            _loc2_.removeMovieClip();
            this.drops[_loc3_] = this.drops[this.drops.length - 1];
            this.drops.pop();
         }
      }
      if(this.drops.length == 0)
      {
         delete this.clip.onEnterFrame;
         this.clip.removeMovieClip();
         false;
      }
   }
}
