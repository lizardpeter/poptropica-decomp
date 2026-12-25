class Explosion
{
   static var SPEED = 20;
   static var MAX_CNT = 15;
   static var GRAVITY = 5;
   function Explosion()
   {
   }
   static function Explode(base, x, y, depth) /*: 8 5 7 6 4 */
   {
      var _loc3_ = base.createEmptyMovieClip("explode" + depth, depth);
      _loc3_._x = x;
      _loc3_._y = y;
      var count = 0;
      _loc3_.onEnterFrame = function()
      {
         var _loc2_ = undefined;
         if(Math.random() < 0.5)
         {
            _loc2_ = this.attachMovie("Flame", "b" + count, count);
         }
         else
         {
            _loc2_ = this.attachMovie("Smoke", "b" + count, count);
         }
         count++;
         if(count >= Explosion.MAX_CNT)
         {
            delete this.onEnterFrame;
         }
         _loc2_._x = 20 * Math.random() - 10;
         _loc2_._y = 20 * Math.random() - 10;
         _loc2_._alpha = 30 + 10 * Math.random();
         _loc2_.vx = 2 * Explosion.SPEED * Math.random() - Explosion.SPEED;
         _loc2_.vy = 2 * Explosion.SPEED * Math.random() - Explosion.SPEED;
         _loc2_._xscale = _loc2_._yscale = 10;
         _loc2_._rotation = 180 * Math.random();
         _loc2_.id = count;
         _loc2_.onEnterFrame = function()
         {
            this._x += this.vx;
            this._y += this.vy;
            this.vx /= 2;
            this.vy /= 2;
            this._xscale += 8;
            this._yscale += 8;
            this._alpha -= 2;
            if(this._alpha <= 0)
            {
               if(this.id == count)
               {
                  this._parent.removeMovieClip();
               }
               this.removeMovieClip();
            }
         };
      };
   }
   static function Pop(base, x, y, depth) /*: 9 6 8 7 5 */
   {
      function fall()
      {
         this._x += this.vx;
         this._y += this.vy;
         this.vy += Explosion.GRAVITY;
      }
      var _loc4_ = base.createEmptyMovieClip("pop" + depth, depth);
      _loc4_._x = x;
      _loc4_._y = y;
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < 4; _loc3_++)
      {
         _loc2_ = _loc4_.attachMovie("Glob", "g" + _loc3_, _loc3_);
         _loc2_._x = 0;
         _loc2_._y = 0;
         _loc2_.vx = 10 * Math.random() + 5;
         _loc2_.vy = -20 * Math.random();
         _loc2_._xscale = _loc2_._yscale = 80 + 70 * Math.random();
         _loc2_.onEnterFrame = fall;
      }
      _loc4_.killSelf = function()
      {
         clearInterval(this.id);
         this.removeMovieClip();
      };
      _loc4_.id = setInterval(_loc4_, "killSelf", 2000);
   }
}
