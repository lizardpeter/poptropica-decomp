class entity.Projectile extends entity.Weapon
{
   function Projectile(container, x, y, asset) /*: 7 6 4 3 5 */
   {
      super();
      super.__set__container(container);
      super.__set__x(x);
      super.__set__y(y);
      super.__set__asset(asset);
      this._mover = new physics.Mover();
      this._mover.__set__x(x);
      this._mover.__set__y(y);
      this.type = "projectile";
   }
   function init()
   {
      super.init();
      super.__get__clip()._xscale = super.__get__clip()._yscale = this.size;
      this.sync();
   }
   function update()
   {
      if(this.homing && this.target != null)
      {
         this._mover.rotateToPosition(this.target.__get__x(), this.target.__get__y());
         this._mover.accelerateByRotation(this._mover.__get__acceleration());
      }
      this._mover.updatePosition();
      this.sync();
   }
   function sync()
   {
      super.__set__x(this._mover.x);
      super.__set__y(this._mover.y);
      super.__get__clip()._rotation = this._mover.rotation;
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
   function get mover()
   {
      return this._mover;
   }
}
