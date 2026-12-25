class Beam extends MovieClip
{
   var omega;
   var onEnterFrame;
   var platform;
   var radius;
   static var Char;
   static var DEG_PER_RAD = 57.29577951308232;
   function Beam()
   {
      super();
      this.omega = 0;
      if(Char == null)
      {
         Char = this._parent.char;
      }
   }
   function init(replace, hit, bm)
   {
      var _loc3_ = this.createEmptyMovieClip("bm_hold",1);
      _loc3_._x = (- bm.width) / 2;
      _loc3_._y = (- bm.height) / 2;
      _loc3_.attachBitmap(bm,1,null,true);
      this._x = replace._x;
      this._y = replace._y;
      this.swapDepths(replace);
      var _loc5_ = replace._name;
      replace.removeMovieClip();
      this._name = _loc5_;
      this.platform = hit;
      this.radius = this._width / 2;
   }
   function enable()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc2_;
      if(Char.currentHit != this.platform)
      {
         if(Math.abs(this.omega) < 0.1)
         {
            delete this.onEnterFrame;
         }
      }
      else
      {
         _loc2_ = Char._x - this.platform._x;
         this.omega += _loc2_ * 1.5 / (80 * this.radius);
      }
      this.omega += (- this._rotation) / 380;
      this.omega *= 0.9;
      this.platform._rotation = this._rotation += DEG_PER_RAD * this.omega;
   }
   function getPlatform()
   {
      return this.platform;
   }
}
