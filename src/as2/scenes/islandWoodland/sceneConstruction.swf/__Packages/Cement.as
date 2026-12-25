class Cement extends MovieClip
{
   var thickness = 12;
   var color = 16711935;
   function Cement()
   {
      super();
      this.filters = [new flash.filters.ColorMatrixFilter([1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0.6, 0])];
   }
   function init(leverClip) /*: 5 4 */
   {
      this.origin = {x: 0, y: 0};
      this.pts = [];
      this.isOn = false;
      this.lever = leverClip;
      this.lever.setUser(this);
   }
   function turnDone()
   {
      if(this.lever.isDown == true)
      {
         this.isOn = true;
         this.onEnterFrame = this.doUpdate;
      }
      else
      {
      }
   }
   function doUpdate()
   {
      this.doDraw();
   }
   function doDraw()
   {
      this.clear();
      this.lineStyle(this.thickness, this.color, 100, true);
      var _loc5_ = undefined;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc9_ = undefined;
      var _loc4_ = undefined;
      var _loc8_ = undefined;
      var _loc7_ = undefined;
      var _loc6_ = undefined;
      var _loc11_ = undefined;
      var _loc10_ = undefined;
      _loc9_ = this.streams.length - 1;
      for(; _loc9_ >= 0; _loc9_--)
      {
         _loc5_ = this.streams[_loc9_];
         _loc4_ = _loc5_.length;
         if(_loc5_ == this.activeStream)
         {
            _loc2_ = this.origin;
            _loc3_ = _loc5_[--_loc4_];
         }
         else
         {
            if(_loc4_ < 2)
            {
               continue;
            }
            _loc2_ = _loc5_[--_loc4_];
            _loc3_ = _loc5_[--_loc4_];
         }
         this.moveTo(_loc2_.x, _loc2_.y);
         while(_loc4_ >= 0)
         {
            _loc3_ = _loc5_[_loc4_--];
            _loc7_ = _loc3_.x - _loc2_.x;
            _loc6_ = _loc3_.y - _loc2_.y;
            _loc8_ = Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
            if(_loc8_ < this.thickness / 2)
            {
               continue;
            }
            this.curveTo(_loc2_.x, _loc2_.y, (_loc3_.x + _loc2_.x) / 2, (_loc3_.y + _loc2_.y) / 2);
            _loc2_ = _loc3_;
         }
         this.lineTo(_loc3_.x, _loc3_.y);
      }
   }
}
