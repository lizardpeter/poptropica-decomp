class entity.PlayerShip extends entity.Ship
{
   var _projectile;
   var _projectile2;
   var _projectile3;
   var projectileContainer;
   var type;
   var _spreadShotActive = false;
   function PlayerShip(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "human";
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      _loc2_.attachMovie("shield","shield",_loc2_.getNextHighestDepth());
      utils.ColorUtils.setClipColor(super.clip.shield,utils.ColorUtils.convertHexToRGB(12904427));
      super.hit = _loc2_.hit;
      super.projectileHit = _loc2_.hit;
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      return _loc2_;
   }
   function init()
   {
      this._projectile = new entity.Projectile(this.projectileContainer,0,0,"bullet");
      this._projectile2 = new entity.Projectile(this.projectileContainer,0,0,"bullet");
      this._projectile3 = new entity.Projectile(this.projectileContainer,0,0,"bullet");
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
      super.mover.maxVelocity = 25;
   }
   function set spreadShot(enable)
   {
      this._projectile2.active = enable;
      this._projectile3.active = enable;
      this._spreadShotActive = enable;
   }
   function update()
   {
      super.mover.snapRotationToPosition(super.container._xmouse,super.container._ymouse);
      super.mover.setVelocityByTargetDistance(super.container._xmouse,super.container._ymouse);
      super.update();
      if(super.invulnerable)
      {
         super.damageCooldown();
      }
      else if(this.health > 20)
      {
         super.clip.shield._alpha--;
      }
      else if(this.health <= 20)
      {
         if(super.clip.shield._alpha == 100)
         {
            super.clip.shield._alpha = 0;
         }
         else
         {
            super.clip.shield._alpha = 100;
         }
      }
   }
   function restoreHealth()
   {
      this.health = 100;
      utils.ColorUtils.removeClipColor(super.clip.shield);
      utils.ColorUtils.setClipColor(super.clip.shield,utils.ColorUtils.convertHexToRGB(12904427));
      super.clip.shield._alpha = 100;
   }
   function takeDamage(damage, impact)
   {
      var _loc3_ = super.takeDamage(damage,impact);
      super.clip.shield._alpha = 100;
      if(this.health <= 40)
      {
         utils.ColorUtils.removeClipColor(super.clip.shield);
         utils.ColorUtils.setClipColor(super.clip.shield,utils.ColorUtils.convertHexToRGB(16711680));
      }
      else if(this.health <= 70)
      {
         utils.ColorUtils.removeClipColor(super.clip.shield);
         utils.ColorUtils.setClipColor(super.clip.shield,utils.ColorUtils.convertHexToRGB(16737792));
      }
      super.clip.shield.art.gotoAndPlay("hit");
      this.spreadShot = false;
      return _loc3_;
   }
   function set rotation(rotation)
   {
      super.clip._rotation = rotation;
      super.mover.rotation = rotation;
   }
   function get spreadShot()
   {
      return this._spreadShotActive;
   }
}
