class Boulder extends MovieClip
{
   var falling;
   var fx;
   var fy;
   var radius;
   var vx;
   var vy;
   static var BitData;
   static var bounce = 1.5;
   function Boulder()
   {
      super();
      this.vx = this.vy = this.fx = this.fy = 0;
      this.falling = true;
      var _loc3_ = this.createEmptyMovieClip("bitClip",1);
      _loc3_.attachBitmap(BitData,1,null,true);
      _loc3_._x = (- _loc3_._width) / 2;
      _loc3_._y = (- _loc3_._height) / 2;
      this.radius = _loc3_._width / 2;
   }
   static function InitBitmap()
   {
      var _loc2_ = _root.camera.scene.attachMovie("BoulderVector","boulderVector1",_root.camera.scene.getNextHighestDepth());
      var _loc3_ = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
      var _loc4_ = new flash.geom.Matrix(1,0,0,1,_loc2_._width / 2,_loc2_._height / 2);
      _loc3_.draw(_loc2_,_loc4_);
      BitData = _loc3_;
      _loc2_.removeMovieClip();
   }
   function testHit(h)
   {
      var _loc6_ = this._x - h._x;
      var _loc5_ = this._y - h._y;
      var _loc7_ = _loc6_ * h.cos + _loc5_ * h.sin;
      if(Math.abs(_loc7_) > h.radius)
      {
         return false;
      }
      var _loc3_ = _loc6_ * h.sin - _loc5_ * h.cos;
      if(Math.abs(_loc3_) > this.radius)
      {
         return false;
      }
      var _loc4_ = this.vx * h.sin - this.vy * h.cos;
      if(_loc4_ * _loc3_ > 0)
      {
         return false;
      }
      if(_loc3_ >= 0)
      {
         this._x += (- _loc3_ + this.radius) * h.sin;
         this._y -= (- _loc3_ + this.radius) * h.cos;
      }
      else
      {
         this._x += (- (_loc3_ + this.radius)) * h.sin;
         this._y += (_loc3_ + this.radius) * h.cos;
      }
      this.fx -= bounce * _loc4_ * h.sin;
      this.fy += bounce * _loc4_ * h.cos;
      return true;
   }
}
