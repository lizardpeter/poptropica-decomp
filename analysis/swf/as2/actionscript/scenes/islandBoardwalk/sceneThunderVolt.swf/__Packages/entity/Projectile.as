class entity.Projectile extends entity.Weapon
{
   var _mover;
   var homing;
   var size;
   var target;
   var type;
   function Projectile(container, x, y, asset)
   {
      super();
      super.container = container;
      super.x = x;
      super.y = y;
      super.asset = asset;
      this._mover = new physics.Mover();
      this._mover.x = x;
      this._mover.y = y;
      this.type = "projectile";
   }
   function init()
   {
      super.init();
      super.clip._xscale = super.clip._yscale = this.size;
      this.sync();
   }
   function update()
   {
      if(this.homing && this.target != null)
      {
         this._mover.rotateToPosition(this.target.x,this.target.y);
         this._mover.accelerateByRotation(this._mover.acceleration);
      }
      this._mover.updatePosition();
      this.sync();
   }
   function sync()
   {
      super.x = this._mover.x;
      super.y = this._mover.y;
      super.clip._rotation = this._mover.rotation;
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
   function get mover()
   {
      return this._mover;
   }
}
