class boat.entity.Boat extends boat.entity.BoatBase
{
   var _autoPilot = false;
   var _rockingTimer = 0;
   var _rippleTimer = 0;
   function Boat(container, x, y, asset) /*: 7 3 6 5 4 */
   {
      super(container, x, y, asset);
      this._fx = container.createEmptyMovieClip(super.__get__clip()._name + "_fx", container.getNextHighestDepth());
   }
   function display(container)
   {
      super.display(container);
      this.setup(super.__get__clip());
   }
   function update() /*: 6 */
   {
      if(this._autoPilot)
      {
         if(utils.Utils.distance(this._targetMapEntity.__get__x(), this._targetMapEntity.__get__y(), super.__get__x(), super.__get__y()) < 50)
         {
            this.dispatchEvent({type: "ReachedTarget", position: this._target, entity: this._targetMapEntity});
            this.endAutoPilot();
         }
         else
         {
            this._mover.rotateToPosition(this._targetMapEntity.__get__x(), this._targetMapEntity.__get__y());
         }
      }
      else
      {
         this._target.x = super.__get__container()._xmouse;
         this._target.y = super.__get__container()._ymouse;
      }
      super.update();
      this.updateGraphics();
   }
   function moveToTarget(target, mapEntity)
   {
      this._autoPilot = true;
      this._target = target;
      if(mapEntity)
      {
         this._targetMapEntity = mapEntity;
      }
   }
   function endAutoPilot()
   {
      this._autoPilot = false;
      this._targetMapEntity = null;
   }
   function updateGraphics()
   {
      var _loc4_ = super.__get__mover().__get__velocityFactor();
      var _loc3_ = super.__get__mover().__get__totalVelocity();
      this._rockingTimer += _loc3_ / 60 + 0.1;
      this.updateDeckPosition(this._rockingTimer);
      this.updateTopPosition(this._rockingTimer);
      this.updatePortholePosition(this._rockingTimer);
      this._rippleTimer += 0.1;
      if(this._rippleTimer > 0.2 * (super.__get__mover().__get__maxVelocity() - _loc3_) + 0.5)
      {
         this._rippleTimer = 0;
         this.addRipple();
      }
   }
   function updatePortholePosition(rockingTimer)
   {
      this._art.porthole._yscale = 120 - 40 * Math.sin(rockingTimer);
      this._art.porthole._y = this._art.porthole.by + 5 * Math.sin(rockingTimer);
   }
   function updateTopPosition(rockingTimer)
   {
      this._art.top._yscale = 95 + 5 * Math.sin(rockingTimer);
      this._art.top._y = this._art.top.by + 6 * Math.sin(rockingTimer);
   }
   function updateDeckPosition(rockingTimer)
   {
      this._art.deck._yscale = 100 - Math.abs(3 * Math.sin(rockingTimer));
      this._art.deck._y = this._art.deck.by + 3 * Math.sin(rockingTimer);
   }
   function addRipple()
   {
      var _loc4_ = this._waves.getNextHighestDepth();
      var _loc3_ = this._waves.attachMovie("Ripple", "ripple" + _loc4_, _loc4_);
      _loc3_._x = super.__get__clip()._x;
      _loc3_._y = super.__get__clip()._y;
      if(this._art.rippleSize)
      {
         _loc3_._width = this._art.rippleSize._width;
         _loc3_._height = this._art.rippleSize._height;
      }
      else
      {
         _loc3_._width = this._art._width * 0.85;
         _loc3_._height = this._art._height * 7;
      }
      _loc3_._rotation = super.__get__clip()._rotation;
      _loc3_.onEnterFrame = Delegate.create(this, this.moveRipple, _loc3_);
   }
   function moveRipple(clip)
   {
      var _loc3_ = 1.5 * super.__get__mover().__get__velocityFactor() + 1.5;
      clip._xscale += _loc3_;
      clip._yscale += _loc3_;
      clip._alpha -= 2;
      if(clip._alpha <= 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function setup(clip)
   {
      this._art = clip.art;
      this._art.deck.by = this._art.deck._y;
      this._art.top.by = this._art.top._y;
      this._art.porthole.by = this._art.porthole._y;
   }
   function set waves(waves)
   {
      this._waves = waves;
   }
}
