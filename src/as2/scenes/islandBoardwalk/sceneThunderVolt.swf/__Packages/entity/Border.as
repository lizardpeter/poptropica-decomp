class entity.Border extends entity.DisplayEntity
{
   var _speed = 0;
   var _brightness = 0;
   function Border(container, x, y, asset) /*: 7 6 4 3 5 */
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
      this.__set__brightness(this.__get__brightness() + this._speed / 100);
   }
   function reset()
   {
      this.__set__x(this.startX);
      this.__set__y(this.startY);
      this.__set__brightness(0);
   }
   function sync()
   {
      super.__set__x(this._mover.x);
      super.__set__y(this._mover.y);
   }
   function set speed(speed)
   {
      this._speed = speed;
      this._mover.__get__velocity().x = speed * this.directionX;
      this._mover.__get__velocity().y = speed * this.directionY;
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
      super.__get__clip()._rotation = rotation;
      this._mover.__set__rotation(rotation);
   }
   function set brightness(brightness)
   {
      this._brightness = brightness;
      super.__get__clip()._alpha = brightness * 100;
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
