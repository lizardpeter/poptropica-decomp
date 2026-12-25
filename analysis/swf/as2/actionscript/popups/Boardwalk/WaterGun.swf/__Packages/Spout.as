class Spout extends MovieClip
{
   var drops;
   static var EMPTY;
   static var COLOR = 52479;
   function Spout()
   {
      super();
      if(EMPTY == null)
      {
         EMPTY = {};
      }
      this.drops = [];
      this.filters = [new flash.filters.ColorMatrixFilter([1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0.6,0])];
   }
   function init()
   {
   }
   function doDraw()
   {
      this.clear();
      var _loc2_;
      var _loc3_;
      var _loc9_;
      var _loc11_;
      var _loc10_;
      var _loc7_;
      var _loc6_;
      var _loc4_;
      var _loc5_;
      var _loc8_ = this.drops.length - 1;
      while(_loc8_ >= 0)
      {
         _loc3_ = this.drops[_loc8_];
         if(_loc3_ == EMPTY)
         {
            _loc2_ = null;
         }
         else if(_loc2_ == null)
         {
            _loc2_ = _loc3_;
            _loc4_ = _loc2_.radius * Math.abs(_loc2_._xscale) / 100;
         }
         else
         {
            _loc11_ = _loc3_._x - _loc2_._x;
            _loc10_ = _loc3_._y - _loc2_._y;
            _loc9_ = Math.sqrt(_loc11_ * _loc11_ + _loc10_ * _loc10_);
            if(_loc9_ >= 2)
            {
               _loc7_ = _loc10_ / _loc9_;
               _loc6_ = (- _loc11_) / _loc9_;
               _loc5_ = _loc3_.radius * Math.abs(_loc3_._xscale) / 100;
               this.beginFill(COLOR,100);
               this.moveTo(_loc2_._x + _loc4_ * _loc7_,_loc2_._y + _loc4_ * _loc6_);
               this.lineTo(_loc3_._x + _loc5_ * _loc7_,_loc3_._y + _loc5_ * _loc6_);
               this.roundEnd(_loc3_,_loc5_ * _loc7_,_loc5_ * _loc6_);
               this.lineTo(_loc2_._x - _loc4_ * _loc7_,_loc2_._y - _loc4_ * _loc6_);
               this.roundEnd(_loc2_,(- _loc4_) * _loc7_,(- _loc4_) * _loc6_);
               _loc4_ = _loc5_;
               _loc2_ = _loc3_;
            }
         }
         _loc8_ = _loc8_ - 1;
      }
      _loc2_._visible = true;
   }
   function roundEnd(p, normx, normy)
   {
      var _loc9_;
      var _loc8_;
      var _loc11_ = p._x + normx;
      var _loc12_ = p._y + normy;
      var _loc13_;
      var _loc14_;
      var _loc10_ = 0.7853981633974483;
      var _loc2_ = _loc10_;
      var _loc3_;
      var _loc4_;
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
         this.curveTo(2 * _loc13_ - 0.5 * (_loc9_ + _loc11_),2 * _loc14_ - 0.5 * (_loc8_ + _loc12_),_loc9_,_loc8_);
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
      var _loc2_;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(mc == this.drops[_loc2_])
         {
            this.drops[_loc2_] = EMPTY;
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.drops[_loc2_] != EMPTY)
         {
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc2_ > 0)
      {
         this.drops.splice(0,_loc2_);
      }
      mc.removeMovieClip();
   }
   function split()
   {
      if(this.drops.length == 0 || this.drops[this.drops.length - 1] == EMPTY)
      {
         return undefined;
      }
      this.drops.push(EMPTY);
   }
}
