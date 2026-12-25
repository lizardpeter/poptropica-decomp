class topDown.clips.DebrisClip extends MovieClip
{
   function DebrisClip()
   {
      super();
   }
   function createEntity()
   {
      var _loc2_ = this.hit.getGeometry();
      _loc2_.x = this._x;
      _loc2_.y = this._y;
      if(this._xscale != 100 || this._yscale != 100)
      {
         _loc2_.scale(this._xscale / 100, this._yscale / 100);
      }
      var _loc7_ = undefined;
      var _loc4_ = this._rotation * topDown.entities.Entity.RAD_PER_DEG;
      if(_loc4_ != 0)
      {
         _loc2_.orient(Math.cos(_loc4_), Math.sin(_loc4_));
      }
      var _loc3_ = this.getVector();
      var _loc5_ = topDown.BitmapRegistry.MakeBitmap(_loc3_._name, _loc3_, true);
      var _loc6_ = _loc5_.height * _loc5_.width / 50;
      if(this.minAngle != null)
      {
         return new topDown.entities.Debris(this._x, this._y, _loc4_, _loc2_, _loc6_, _loc5_, _loc3_._x, _loc3_._y, this.minAngle, this.maxAngle);
      }
      else
      {
         return new topDown.entities.Debris(this._x, this._y, _loc4_, _loc2_, _loc6_, _loc5_, _loc3_._x, _loc3_._y);
      }
   }
   function getVector()
   {
      var _loc2_ = undefined;
      for(var _loc3_ in this)
      {
         _loc2_ = this[_loc3_];
         if(typeof _loc2_ != "movieclip" || _loc2_ == this.hit)
         {
            continue;
         }
         return _loc2_;
      }
   }
}
