class entity.TriclopsBoss extends entity.Boss
{
   var _dir = -1;
   var _preRamX = 0;
   var _preRamY = 0;
   function TriclopsBoss(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "triclops";
   }
   function init()
   {
      super.__set__rotation(180);
      this.value = 10000;
      super.__get__mover().__set__maxVelocity(2.5);
      this.impactResistance = 0;
      this.impactDamage = 50;
      this.boss = true;
      var _loc5_ = new entity.Projectile(this.projectileContainer, 0, 0, "bullet");
      _loc5_.__get__mover().__set__maxVelocity(4);
      _loc5_.color = 16711680;
      _loc5_.damage = 10;
      _loc5_.cooldown = 28;
      _loc5_.size = 200;
      _loc5_.origin = new flash.geom.Point(-60, -80);
      super.addWeapon(_loc5_);
      var _loc4_ = new entity.Projectile(this.projectileContainer, 0, 0, "bigBullet");
      _loc4_.__get__mover().__set__maxVelocity(5);
      _loc4_.color = 16711680;
      _loc4_.damage = 20;
      _loc4_.cooldown = 30;
      _loc4_.origin = new flash.geom.Point(0, -20);
      _loc4_.target = this.target;
      super.addWeapon(_loc4_);
      var _loc3_ = new entity.Projectile(this.projectileContainer, 0, 0, "bullet");
      _loc3_.__get__mover().__set__maxVelocity(4);
      _loc3_.color = 16711680;
      _loc3_.damage = 10;
      _loc3_.cooldown = 28;
      _loc3_.origin = new flash.geom.Point(60, -80);
      _loc3_.size = 200;
      super.addWeapon(_loc3_);
      super.init();
   }
   function die()
   {
      super.die();
      this._state = "die";
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      trace("shooter :: triclops : " + _loc2_ + " : " + super.__get__x() + "," + super.__get__y());
      return _loc2_;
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
            super.__get__mover().setVelocityByRotation(1);
            if(this._stateTimer > 200)
            {
               this._state = "attack";
               this._stateTimer = 0;
               this.weaponsActive = true;
               super.__get__mover().setVelocityByRotation(0);
            }
            break;
         case "attack":
            if(this._stateTimer > 240)
            {
               this._preRamX = Number(super.__get__x());
               this._preRamY = Number(super.__get__y());
               this._state = "preRam";
               this._stateTimer = 0;
               this.weaponsActive = false;
               super.__get__mover().setVelocityByRotation(0);
               super.__get__mover().__get__velocity().y = -3;
            }
            else
            {
               if(super.__get__x() > 540 && this._dir > 0)
               {
                  this._dir = -1;
               }
               else if(super.__get__x() < 100 && this._dir < 0)
               {
                  this._dir = 1;
               }
               super.__get__mover().__get__velocity().x = this._dir * super.__get__mover().__get__maxVelocity();
            }
            break;
         case "preRam":
            if(this._stateTimer > 20)
            {
               this._state = "ram";
               this._stateTimer = 0;
               super.__get__mover().setVelocityByTargetPosition(17, this.target.__get__x(), this.target.__get__y());
            }
            break;
         case "ram":
            if(this._stateTimer > 30)
            {
               this._stateTimer = 0;
               this._state = "return";
            }
            break;
         case "return":
            super.__get__mover().setVelocityByTargetPosition(10, this._preRamX, this._preRamY);
            if(Math.abs(this._preRamX - super.__get__x()) <= 10 && Math.abs(this._preRamY - super.__get__y()) <= 10)
            {
               this._state = "attack";
               super.__set__x(this._preRamX);
               super.__set__y(this._preRamY);
               this._stateTimer = 0;
               this.weaponsActive = true;
               super.__get__mover().setVelocityByRotation(0);
            }
            break;
         case "exit":
            super.__get__mover().setVelocityByRotation(5);
            break;
         case "die":
            this.weaponsActive = false;
            utils.ColorUtils.setClipColor(super.__get__clip(), utils.ColorUtils.convertHexToRGB(this.damageColor));
            if(super.__get__x() > 420 && this._dir > 0)
            {
               this._dir = -1;
            }
            else if(super.__get__x() < 220 && this._dir < 0)
            {
               this._dir = 1;
            }
            super.__get__mover().__get__velocity().x = this._dir * super.__get__mover().__get__maxVelocity();
            super.__get__mover().__get__velocity().y = 2;
            break;
      }
      super.updateState();
   }
}
