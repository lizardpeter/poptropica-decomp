class boat.entity.LightBeam extends entity.MapEntity
{
   var _initX;
   var _initY;
   var _mover;
   var _target;
   function LightBeam(container, x, y, asset)
   {
      super(container,x,y,asset);
      this._initX = x;
      this._initY = y;
      this._mover = new physics.Mover();
      this._mover.friction = 0.8;
      this._mover.x = x;
      this._mover.y = y;
      this._target = new flash.geom.Point(0,0);
      this.display(container);
   }
   function display(container)
   {
      if(container == undefined)
      {
         container = super.container;
      }
      var _loc2_ = super.display(container);
      _loc2_.blendMode = "add";
      return _loc2_;
   }
   function update()
   {
      this.updateRotation();
      var _loc2_ = this._target.x - this._mover.x;
      var _loc3_ = this._target.y - this._mover.y;
      this._mover.velocity.x = _loc2_ * 0.05;
      this._mover.velocity.y = _loc3_ * 0.05;
      this._mover.applyFriction();
      this._mover.updatePosition();
      this.sync();
   }
   function snapToTarget()
   {
      this._mover.x = this._target.x;
      this._mover.y = this._target.y;
      this.updateRotation();
      this.sync();
   }
   function updateRotation()
   {
      var _loc4_ = utils.Utils.distance(this._initX,this._initY,this._mover.x,this._mover.y);
      var _loc6_ = 500;
      var _loc5_ = 1000;
      var _loc3_ = 0;
      super.clip.spot._alpha = 100;
      super.clip.beam._alpha = 100;
      super.clip.beam._yscale = 100;
      if(_loc4_ < _loc6_)
      {
         _loc3_ = _loc4_ / _loc6_ * 100;
         super.clip.beam._alpha = _loc3_;
         if(_loc3_ < 50)
         {
            super.clip.spot._alpha = _loc3_ * 2;
         }
      }
      else if(_loc4_ > _loc5_)
      {
         _loc3_ = (_loc5_ - (_loc4_ - _loc5_)) / _loc5_;
         super.clip.beam._alpha *= _loc3_;
         super.clip.spot._alpha *= _loc3_;
      }
      super.clip.spot._alpha *= 0.8;
      var _loc7_ = _loc4_ / 550 * 100 + 75;
      var _loc8_ = _loc4_ / 440 * 100 + 50;
      super.clip._xscale = _loc7_;
      super.clip._yscale = _loc8_;
      this._mover.snapRotationToPosition(this._initX,this._initY);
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
      super.clip._rotation = rotation;
      this._mover.rotation = rotation;
   }
   function get mover()
   {
      return this._mover;
   }
   function get target()
   {
      return this._target;
   }
}
