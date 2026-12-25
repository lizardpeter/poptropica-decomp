class entity.SpynorBoss extends entity.Boss
{
   var _initX = 0;
   var _initY = 0;
   var _bounceVelocity = 4;
   function SpynorBoss(container, x, y, asset) /*: 8 6 7 5 4 */
   {
      super(container, x, y, asset);
      this.type = "spynor";
      trace("shooter :: creating spynor " + arguments);
   }
   function init()
   {
      this.value = 100000;
      super.__get__mover().__set__rotationFriction(0.9);
      super.__get__mover().__set__friction(0.95);
      super.__get__mover().__set__rotationAcceleration(0.25);
      super.__get__mover().__set__acceleration(0.2);
      super.__get__mover().__set__maxVelocity(2.5);
      this.impactResistance = 0;
      this.impactDamage = 50;
      this.boss = true;
      this._gun1 = new entity.Projectile(this.projectileContainer, 0, 0, "bigBullet");
      this._gun1.__get__mover().__set__maxVelocity(10);
      this._gun1.color = 16724736;
      this._gun1.damage = 20;
      this._gun1.cooldown = 20;
      this._gun1.size = 100;
      this._gun1.origin = new flash.geom.Point(0, -40);
      super.addWeapon(this._gun1);
      super.init();
      if(this.flipped)
      {
         super.__set__rotation(180);
      }
   }
   function die()
   {
      super.die();
      this.brother = null;
      this._state = "die";
   }
   function display(container)
   {
      var _loc3_ = super.display(container);
      super.__set__projectileHit(_loc3_.hit);
      this.projectileBarrier = _loc3_.barrier;
      return _loc3_;
   }
   function update()
   {
      super.update();
   }
   function updateState()
   {
      switch(this._state)
      {
         case "enter":
            super.__get__mover().__get__velocity().x = this._bounceVelocity;
            super.__get__mover().__get__velocity().y = this._bounceVelocity;
            this._state = "bounce";
            this._stateTimer = 0;
            this.weaponsActive = true;
            break;
         case "separate":
            this._patrolTarget = new flash.geom.Point(-100, this.sceneHeight + 100);
            if(this.flipped)
            {
               this._patrolTarget = new flash.geom.Point(this.sceneWidth + 100, this.sceneHeight + 100);
            }
            this._gun1.__get__mover().__set__maxVelocity(8);
            this._gun1.color = 16724736;
            this._gun1.damage = 10;
            this._gun1.cooldown = 36;
            this._gun1.size = 100;
            this._gun1.origin = new flash.geom.Point(0, -40);
            this._gun1.target = this.target;
            this._stateTimer = 0;
            this._state = "patrol";
            break;
         case "patrol":
            super.__get__mover().accelerateByRotation(super.__get__mover().__get__acceleration());
            super.__get__mover().rotateToPosition(this._patrolTarget.x, this._patrolTarget.y);
            super.__get__mover().applyFriction();
            super.__get__mover().updatePosition();
            if(this._stateTimer > 100)
            {
               this._stateTimer = 0;
               this._state = "follow";
            }
            break;
            break;
         case "follow":
            super.__get__mover().accelerateByRotation(super.__get__mover().__get__acceleration());
            super.__get__mover().rotateToPosition(this.target.__get__x(), this.target.__get__y());
            super.__get__mover().applyFriction();
            super.__get__mover().updatePosition();
            if(this._stateTimer > 240)
            {
               this._stateTimer = 0;
               this._state = "patrol";
            }
            break;
         case "connect":
            break;
         case "bounce":
            if(super.__get__x() > this.sceneWidth)
            {
               super.__get__mover().__get__velocity().x = -this._bounceVelocity;
            }
            else if(super.__get__x() < 0)
            {
               super.__get__mover().__get__velocity().x = this._bounceVelocity;
            }
            if(super.__get__y() > this.sceneHeight)
            {
               super.__get__mover().__get__velocity().y = -this._bounceVelocity;
            }
            else if(super.__get__y() < 0)
            {
               super.__get__mover().__get__velocity().y = this._bounceVelocity;
            }
            if(this.health < 250)
            {
               this._state = "separate";
               this.brother.__set__state("separate");
            }
            break;
         case "die":
            this.weaponsActive = false;
            utils.ColorUtils.setClipColor(super.__get__clip(), utils.ColorUtils.convertHexToRGB(this.damageColor));
            break;
      }
      super.updateState();
   }
   function setEnterPoint()
   {
      var _loc3_ = 100;
      var _loc4_ = utils.Utils.pickRandomElement([new flash.geom.Point(this.sceneWidth * 0.5, -_loc3_), new flash.geom.Point(this.sceneWidth * 0.5, this.sceneHeight + _loc3_), new flash.geom.Point(-_loc3_, this.sceneHeight * 0.5), new flash.geom.Point(this.sceneWidth + _loc3_, this.sceneHeight * 0.5)]);
      this.setDirectionFromPosition(_loc4_.x, _loc4_.y);
      this._initX = super.__set__x(_loc4_.x);
      this._initY = super.__set__y(_loc4_.y);
   }
   function setDirectionFromPosition(x, y) /*: 5 4 3 */
   {
      if(x > this.sceneWidth)
      {
         super.__set__rotation(-90);
      }
      else if(x < 0)
      {
         super.__set__rotation(90);
      }
      else if(y > this.sceneHeight)
      {
         super.__set__rotation(0);
      }
      else if(y < 0)
      {
         super.__set__rotation(180);
      }
      trace("shooter direction : " + [x, y, super.__get__clip()._rotation]);
   }
}
