class Spout extends MovieClip
{
   static var COLOR = 52479;
   function Spout()
   {
      super();
      if(Spout.EMPTY == null)
      {
         Spout.EMPTY = {};
      }
      this.drops = [];
      this.filters = [new flash.filters.ColorMatrixFilter([1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0.6, 0])];
   }
   function init()
   {
   }
   function doDraw()
   {
      this.clear();
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc9_ = undefined;
      var _loc11_ = undefined;
      var _loc10_ = undefined;
      var _loc7_ = undefined;
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      var _loc5_ = undefined;
      var _loc8_ = this.drops.length - 1;
      for(; _loc8_ >= 0; _loc8_--)
      {
         _loc3_ = this.drops[_loc8_];
         if(_loc3_ == Spout.EMPTY)
         {
            _loc2_ = null;
            continue;
         }
         else if(_loc2_ == null)
         {
            _loc2_ = _loc3_;
            _loc4_ = _loc2_.radius * Math.abs(_loc2_._xscale) / 100;
            continue;
         }
         _loc11_ = _loc3_._x - _loc2_._x;
         _loc10_ = _loc3_._y - _loc2_._y;
         _loc9_ = Math.sqrt(_loc11_ * _loc11_ + _loc10_ * _loc10_);
         if(_loc9_ < 2)
         {
            continue;
         }
         _loc7_ = _loc10_ / _loc9_;
         _loc6_ = -_loc11_ / _loc9_;
         _loc5_ = _loc3_.radius * Math.abs(_loc3_._xscale) / 100;
         this.beginFill(Spout.COLOR, 100);
         this.moveTo(_loc2_._x + _loc4_ * _loc7_, _loc2_._y + _loc4_ * _loc6_);
         this.lineTo(_loc3_._x + _loc5_ * _loc7_, _loc3_._y + _loc5_ * _loc6_);
         this.roundEnd(_loc3_, _loc5_ * _loc7_, _loc5_ * _loc6_);
         this.lineTo(_loc2_._x - _loc4_ * _loc7_, _loc2_._y - _loc4_ * _loc6_);
         this.roundEnd(_loc2_, -_loc4_ * _loc7_, -_loc4_ * _loc6_);
         _loc4_ = _loc5_;
         _loc2_ = _loc3_;
      }
      _loc2_._visible = true;
   }
   function roundEnd(p, normx, normy) /*: 15 5 7 6 */
   {
      var _loc9_ = undefined;
      var _loc8_ = undefined;
      var _loc11_ = p._x + normx;
      var _loc12_ = p._y + normy;
      var _loc13_ = undefined;
      var _loc14_ = undefined;
      var _loc10_ = 0.7853981633974483;
      var _loc2_ = _loc10_;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      while(_loc2_ <= 3.141592653589793)
      {
         _loc4_ = Math.cos(_loc2_);
         _loc3_ = Math.sin(_loc2_);
         _loc9_ = p._x + normx * _loc4_ - normy * _loc3_;
         _loc8_ = p._y + normy * _loc4_ + normx * _loc3_;
         _loc4_ = Math.cos(_loc2_ - _loc10_ / 2);
         _loc3_ = Math.sin(_loc2_ - _loc10_ / 2);
         _loc13_ = p._x + normx * _loc4_ - normy * _loc3_;
         _loc14_ = p._y + normy * _loc4_ + normx * _loc3_;
         this.curveTo(2 * _loc13_ - 0.5 * (_loc9_ + _loc11_), 2 * _loc14_ - 0.5 * (_loc8_ + _loc12_), _loc9_, _loc8_);
         _loc11_ = _loc9_;
         _loc12_ = _loc8_;
         _loc2_ += _loc10_;
      }
   }
   function addDrop(mc)
   {
      this.drops.push(mc);
      mc._visible = false;
   }
   function splitAt(mc)
   {
      var _loc3_ = this.drops.length;
      var _loc2_ = undefined;
      for(_loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(mc == this.drops[_loc2_])
         {
            this.drops[_loc2_] = Spout.EMPTY;
            break;
         }
      }
      for(_loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.drops[_loc2_] != Spout.EMPTY)
         {
            break;
         }
      }
      if(_loc2_ > 0)
      {
         this.drops.splice(0, _loc2_);
      }
      mc.removeMovieClip();
   }
   function split()
   {
      if(this.drops.length == 0 || this.drops[this.drops.length - 1] == Spout.EMPTY)
      {
         return;
      }
      this.drops.push(Spout.EMPTY);
   }
}
