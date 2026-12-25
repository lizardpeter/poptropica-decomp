class entity.PlayerShip extends entity.Ship
{
   var _spreadShotActive = false;
   function PlayerShip(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "human";
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      _loc2_.attachMovie("shield", "shield", _loc2_.getNextHighestDepth());
      utils.ColorUtils.setClipColor(super.__get__clip().shield, utils.ColorUtils.convertHexToRGB(12904427));
      super.__set__hit(_loc2_.hit);
      super.__set__projectileHit(_loc2_.hit);
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      return _loc2_;
   }
   function init()
   {
      this._projectile = new entity.Projectile(this.projectileContainer, 0, 0, "bullet");
      this._projectile2 = new entity.Projectile(this.projectileContainer, 0, 0, "bullet");
      this._projectile3 = new entity.Projectile(this.projectileContainer, 0, 0, "bullet");
      this._projectile2.active = false;
      this._projectile3.active = false;
      this._projectile2.rotationOffset = -25;
      this._projectile3.rotationOffset = 25;
      this._projectile2.secondary = true;
      this._projectile3.secondary = true;
      super.addWeapon(this._projectile);
      super.addWeapon(this._projectile2);
      super.addWeapon(this._projectile3);
      super.init();
      super.__get__mover().__set__maxVelocity(25);
   }
   function set spreadShot(enable)
   {
      this._projectile2.active = enable;
      this._projectile3.active = enable;
      this._spreadShotActive = enable;
   }
   function update()
   {
      super.__get__mover().snapRotationToPosition(super.__get__container()._xmouse, super.__get__container()._ymouse);
      super.__get__mover().setVelocityByTargetDistance(super.__get__container()._xmouse, super.__get__container()._ymouse);
      super.update();
      if(super.__get__invulnerable())
      {
         super.damageCooldown();
      }
      else if(this.health > 20)
      {
         super.__get__clip().shield._alpha--;
      }
      else if(this.health <= 20)
      {
         if(super.__get__clip().shield._alpha == 100)
         {
            super.__get__clip().shield._alpha = 0;
         }
         else
         {
            super.__get__clip().shield._alpha = 100;
         }
      }
   }
   function restoreHealth()
   {
      this.health = 100;
      utils.ColorUtils.removeClipColor(super.__get__clip().shield);
      utils.ColorUtils.setClipColor(super.__get__clip().shield, utils.ColorUtils.convertHexToRGB(12904427));
      super.__get__clip().shield._alpha = 100;
   }
   function takeDamage(damage, impact)
   {
      var _loc3_ = super.takeDamage(damage, impact);
      super.__get__clip().shield._alpha = 100;
      if(this.health <= 40)
      {
         utils.ColorUtils.removeClipColor(super.__get__clip().shield);
         utils.ColorUtils.setClipColor(super.__get__clip().shield, utils.ColorUtils.convertHexToRGB(16711680));
      }
      else if(this.health <= 70)
      {
         utils.ColorUtils.removeClipColor(super.__get__clip().shield);
         utils.ColorUtils.setClipColor(super.__get__clip().shield, utils.ColorUtils.convertHexToRGB(16737792));
      }
      super.__get__clip().shield.art.gotoAndPlay("hit");
      this.__set__spreadShot(false);
      return _loc3_;
   }
   function set rotation(rotation)
   {
      super.__get__clip()._rotation = rotation;
      super.__get__mover().__set__rotation(rotation);
   }
   function get spreadShot()
   {
      return this._spreadShotActive;
   }
}
