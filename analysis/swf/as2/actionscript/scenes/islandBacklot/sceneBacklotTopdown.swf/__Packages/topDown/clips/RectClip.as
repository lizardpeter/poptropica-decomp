class topDown.clips.RectClip extends MovieClip
{
   function RectClip()
   {
      super();
   }
   function createEntity()
   {
      var _loc2_;
      var _loc4_;
      var _loc3_;
      if(this._rotation != 0)
      {
         _loc2_ = this._rotation * 3.141592653589793 / 180;
         this._rotation = 0;
         _loc4_ = new topDown.euclid.Rect(this._x,this._y,this._width,this._height);
         _loc4_.orient(Math.cos(_loc2_),Math.sin(_loc2_));
         _loc3_ = new topDown.entities.Entity(this._x,this._y,_loc2_,_loc4_);
         return _loc3_;
      }
      _loc4_ = new topDown.euclid.Rect(this._x,this._y,this._width,this._height);
      _loc3_ = new topDown.entities.Entity(this._x,this._y,0,_loc4_);
      return _loc3_;
   }
   function getGeometry()
   {
      var _loc2_;
      var _loc3_;
      if(this._rotation != 0)
      {
         _loc2_ = this._rotation * 3.141592653589793 / 180;
         this._rotation = 0;
         _loc3_ = new topDown.euclid.Rect(this._x,this._y,this._width,this._height);
         _loc3_.orient(Math.cos(_loc2_),Math.sin(_loc2_));
         return _loc3_;
      }
      return new topDown.euclid.Rect(this._x,this._y,this._width,this._height);
   }
}
