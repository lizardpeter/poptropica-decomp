class MiniMax
{
   static var ABS_MIN = -10000;
   static var ABS_MAX = 10000;
   static var NO_MOVE = {};
   function MiniMax(client, uFunc)
   {
      this.usr = client;
      this.util = uFunc;
   }
   function maximize(d, alt_min, alt_max) /*: 9 7 8 5 */
   {
      if(d >= this.maxDepth || this.usr.isTerminal())
      {
         return this.util.call(this.usr);
      }
      var _loc2_ = MiniMax.ABS_MIN;
      var _loc6_ = this.usr.getMoves();
      if(_loc6_.length == 0)
      {
         return this.util.call(this.usr);
      }
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      while(_loc6_.length > 0)
      {
         _loc3_ = _loc6_.pop();
         this.usr.doMove(_loc3_);
         _loc4_ = this.minimize(d + 1, alt_min, alt_max);
         this.usr.undoMove(_loc3_);
         if(_loc4_ > _loc2_)
         {
            _loc2_ = _loc4_;
            if(_loc2_ >= alt_min)
            {
               return MiniMax.ABS_MAX;
            }
            else if(_loc2_ > alt_max)
            {
               alt_max = _loc2_;
            }
            if(d == 0)
            {
               this.myBest = _loc3_;
            }
         }
      }
      return _loc2_;
   }
   function minimize(d, alt_min, alt_max) /*: 9 7 6 8 */
   {
      if(d >= this.maxDepth || this.usr.isTerminal())
      {
         return this.util.call(this.usr);
      }
      var _loc2_ = MiniMax.ABS_MAX;
      var _loc4_ = this.usr.getMoves();
      if(_loc4_.length == 0)
      {
         return this.util.call(this.usr);
      }
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      while(_loc4_.length > 0)
      {
         _loc3_ = _loc4_.splice(Math.floor(_loc4_.length * Math.random), 1)[0];
         this.usr.doMove(_loc3_);
         _loc5_ = this.maximize(d + 1, alt_min, alt_max);
         this.usr.undoMove(_loc3_);
         if(_loc5_ < _loc2_)
         {
            _loc2_ = _loc5_;
            if(_loc2_ <= alt_max)
            {
               return MiniMax.ABS_MIN;
            }
            else if(_loc2_ < alt_min)
            {
               alt_min = _loc2_;
            }
            if(d == 0)
            {
               this.myBest = _loc3_;
            }
         }
      }
      return _loc2_;
   }
   function findMax(cut_depth)
   {
      this.maxDepth = cut_depth;
      this.myBest = null;
      var _loc2_ = this.maximize(0, MiniMax.ABS_MAX, MiniMax.ABS_MIN);
      return this.myBest;
   }
   function findMin(cut_depth)
   {
      this.maxDepth = cut_depth;
      this.myBest = null;
      var _loc2_ = this.minimize(0, MiniMax.ABS_MAX, MiniMax.ABS_MIN);
      return this.myBest;
   }
}
