class entity.Item extends entity.DisplayEntity
{
   function Item(container, x, y, asset) /*: 7 6 4 3 5 */
   {
      super();
      super.__set__container(container);
      super.__set__x(x);
      super.__set__y(y);
      super.__set__asset(asset);
      this._mover = new physics.Mover();
      this._mover.__set__x(x);
      this._mover.__set__y(y);
   }
   function init()
   {
      this.display(super.__get__container());
      this.sync();
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      return _loc2_;
   }
   function update()
   {
      this._mover.updatePosition();
      this._mover.rotation += 5;
      this.sync();
   }
   function sync()
   {
      super.__set__x(this._mover.x);
      super.__set__y(this._mover.y);
      super.__get__clip()._rotation = this._mover.rotation;
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function set x(x)
   {
      super.__set__x(x);
      this._mover.__set__x(x);
   }
   function set y(y)
   {
      super.__set__y(y);
      this._mover.__set__y(y);
   }
   function set rotation(rotation)
   {
      if(super.__get__clip())
      {
         super.__get__clip()._rotation = rotation;
      }
      this._mover.__set__rotation(rotation);
   }
   function get rotation()
   {
      return Number(this._mover.__get__rotation());
   }
   function get mover()
   {
      return this._mover;
   }
}
