class entity.Border extends entity.DisplayEntity
{
   var _mover;
   var directionX;
   var directionY;
   var startX;
   var startY;
   var _speed = 0;
   var _brightness = 0;
   function Border(container, x, y, asset)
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
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      return _loc2_;
   }
   function update()
   {
      this._mover.updatePosition();
      this.sync();
      this.brightness += this._speed / 100;
   }
   function reset()
   {
      this.x = this.startX;
      this.y = this.startY;
      this.brightness = 0;
   }
   function sync()
   {
      super.x = this._mover.x;
      super.y = this._mover.y;
   }
   function set speed(speed)
   {
      this._speed = speed;
      this._mover.velocity.x = speed * this.directionX;
      this._mover.velocity.y = speed * this.directionY;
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
      super.clip._rotation = rotation;
      this._mover.rotation = rotation;
   }
   function set brightness(brightness)
   {
      this._brightness = brightness;
      super.clip._alpha = brightness * 100;
   }
   function get mover()
   {
      return this._mover;
   }
   function get brightness()
   {
      return this._brightness;
   }
}
