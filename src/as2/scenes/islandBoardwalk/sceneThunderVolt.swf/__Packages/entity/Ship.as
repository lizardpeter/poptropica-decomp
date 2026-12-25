class entity.Ship extends entity.DisplayEntity
{
   var weaponsActive = false;
   var human = false;
   var health = 5;
   var damageColor = 16711680;
   var impactDamage = 20;
   var impactResistance = 1;
   var preciseHitTest = false;
   var _invulnerable = false;
   var _damageCooldownWait = 0;
   var _damageEffectWait = 0;
   function Ship(container, x, y, asset) /*: 7 6 4 3 5 */
   {
      super();
      super.__set__container(container);
      super.__set__x(x);
      super.__set__y(y);
      super.__set__asset(asset);
      this._mover = new physics.Mover();
      this._mover.__set__x(x);
      this._mover.__set__y(y);
      this._weapons = new GroupManager();
   }
   function die() /*: 6 */
   {
      this.dispatchEvent({type: "Dead", shipType: this.type, id: super.__get__id()});
      this._invulnerable = true;
   }
   function init()
   {
      this.display(super.__get__container());
      this.sync();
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
      if(this._damageEffectWait > 0)
      {
         this._damageEffectWait--;
         if(this._damageEffectWait < 1)
         {
            utils.ColorUtils.removeClipColor(super.__get__clip());
         }
      }
      this._weapons.applyToAll("updateWait");
   }
   function takeDamage(damage, impact)
   {
      if(!this._invulnerable)
      {
         if(impact)
         {
            damage *= this.impactResistance;
            if(damage == 0)
            {
               return false;
            }
         }
         utils.ColorUtils.setClipColor(super.__get__clip(), utils.ColorUtils.convertHexToRGB(this.damageColor));
         this._damageEffectWait = 4;
         this.health -= damage;
         if(this.health <= 0)
         {
            return true;
         }
      }
      return false;
   }
   function damageCooldown()
   {
      this._damageCooldownWait--;
      if(super.__get__clip()._alpha == 100)
      {
         super.__get__clip()._alpha = 0;
      }
      else
      {
         super.__get__clip()._alpha = 100;
      }
      if(this._damageCooldownWait < 1)
      {
         this._invulnerable = false;
         this._damageCooldownWait = 0;
         super.__get__clip()._alpha = 100;
      }
   }
   function addWeapon(weapon)
   {
      weapon.__set__id(this._weapons.addElement(weapon));
      weapon.source = super.id;
      weapon.parentType = this.type;
      return Number(weapon.__get__id());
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
      if(super.__get__clip())
      {
         super.__get__clip()._rotation = rotation;
      }
      this._mover.__set__rotation(rotation);
   }
   function get rotation()
   {
      return Number(this._mover.__get__rotation());
   }
   function get weapons()
   {
      return this._weapons;
   }
   function get mover()
   {
      return this._mover;
   }
   function get invulnerable()
   {
      return this._invulnerable;
   }
   function set invulnerable(invulnerable)
   {
      this._invulnerable = invulnerable;
      this._damageCooldownWait = 31;
   }
   function get projectileHit()
   {
      if(this._projectileHit == null)
      {
         return this._clip;
      }
      else
      {
         return this._projectileHit;
      }
   }
   function set projectileHit(projectileHit)
   {
      this._projectileHit = projectileHit;
   }
}
