class topDown.clips.CircleClip extends MovieClip
{
   function CircleClip()
   {
      super();
   }
   function createEntity()
   {
      var _loc2_ = new topDown.entities.Entity(this._x, this._y, 0, <topDown.euclid.Geometry>(new topDown.euclid.Circle(this._x, this._y, this._width / 2)));
      return _loc2_;
   }
   function getGeometry()
   {
      return new topDown.euclid.Circle(this._x, this._y, this._width / 2);
   }
}
