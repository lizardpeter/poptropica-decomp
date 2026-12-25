class boat.entity.LightBeam extends entity.MapEntity
{
   function LightBeam(container, x, y, asset) /*: 7 5 4 3 6 */
   {
      super(container, x, y, asset);
      this._initX = x;
      this._initY = y;
      this._mover = new physics.Mover();
      this._mover.__set__friction(0.8);
      this._mover.__set__x(x);
      this._mover.__set__y(y);
      this._target = new flash.geom.Point(0, 0);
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
      var _loc2_ = this._target.x - this._mover.__get__x();
      var _loc3_ = this._target.y - this._mover.__get__y();
      this._mover.__get__velocity().x = _loc2_ * 0.05;
      this._mover.__get__velocity().y = _loc3_ * 0.05;
      this._mover.applyFriction();
      this._mover.updatePosition();
      this.sync();
   }
   function snapToTarget()
   {
      this._mover.__set__x(this._target.x);
      this._mover.__set__y(this._target.y);
      this.updateRotation();
      this.sync();
   }
   function updateRotation()
   {
      var _loc4_ = utils.Utils.distance(this._initX, this._initY, this._mover.__get__x(), this._mover.__get__y());
      var _loc6_ = 500;
      var _loc5_ = 1000;
      var _loc3_ = 0;
      super.__get__clip().spot._alpha = 100;
      super.__get__clip().beam._alpha = 100;
      super.__get__clip().beam._yscale = 100;
      if(_loc4_ < _loc6_)
      {
         _loc3_ = _loc4_ / _loc6_ * 100;
         super.__get__clip().beam._alpha = _loc3_;
         if(_loc3_ < 50)
         {
            super.__get__clip().spot._alpha = _loc3_ * 2;
         }
      }
      else if(_loc4_ > _loc5_)
      {
         _loc3_ = (_loc5_ - (_loc4_ - _loc5_)) / _loc5_;
         super.__get__clip().beam._alpha *= _loc3_;
         super.__get__clip().spot._alpha *= _loc3_;
      }
      super.__get__clip().spot._alpha *= 0.8;
      var _loc7_ = _loc4_ / 550 * 100 + 75;
      var _loc8_ = _loc4_ / 440 * 100 + 50;
      super.__get__clip()._xscale = _loc7_;
      super.__get__clip()._yscale = _loc8_;
      this._mover.snapRotationToPosition(this._initX, this._initY);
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
      super.__get__clip()._rotation = rotation;
      this._mover.__set__rotation(rotation);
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
