class entity.Item extends entity.DisplayEntity
{
   var _mover;
   function Item(container, x, y, asset)
   {
      super();
      super.container = container;
      super.x = x;
      super.y = y;
      super.asset = asset;
      this._mover = new physics.Mover();
      this._mover.x = x;
      this._mover.y = y;
   }
   function init()
   {
      this.display(super.container);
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
      super.x = this._mover.x;
      super.y = this._mover.y;
      super.clip._rotation = this._mover.rotation;
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function set x(x)
   {
      super.x = x;
      this._mover.x = x;
   }
   function set y(y)
   {
      super.y = y;
      this._mover.y = y;
   }
   function set rotation(rotation)
   {
      if(super.clip)
      {
         super.clip._rotation = rotation;
      }
      this._mover.rotation = rotation;
   }
   function get rotation()
   {
      return Number(this._mover.rotation);
   }
   function get mover()
   {
      return this._mover;
   }
}
