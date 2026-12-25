class entity.Ship extends entity.DisplayEntity
{
   var _clip;
   var _mover;
   var _projectileHit;
   var _weapons;
   var dispatchEvent;
   var type;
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
   function Ship(container, x, y, asset)
   {
      super();
      super.container = container;
      super.x = x;
      super.y = y;
      super.asset = asset;
      this._mover = new physics.Mover();
      this._mover.x = x;
      this._mover.y = y;
      this._weapons = new GroupManager();
   }
   function die()
   {
      this.dispatchEvent({type:"Dead",shipType:this.type,id:super.id});
      this._invulnerable = true;
   }
   function init()
   {
      this.display(super.container);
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
         this._damageEffectWait = this._damageEffectWait - 1;
         if(this._damageEffectWait < 1)
         {
            utils.ColorUtils.removeClipColor(super.clip);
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
         utils.ColorUtils.setClipColor(super.clip,utils.ColorUtils.convertHexToRGB(this.damageColor));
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
      this._damageCooldownWait = this._damageCooldownWait - 1;
      if(super.clip._alpha == 100)
      {
         super.clip._alpha = 0;
      }
      else
      {
         super.clip._alpha = 100;
      }
      if(this._damageCooldownWait < 1)
      {
         this._invulnerable = false;
         this._damageCooldownWait = 0;
         super.clip._alpha = 100;
      }
   }
   function addWeapon(weapon)
   {
      weapon.id = this._weapons.addElement(weapon);
      weapon.source = super.id;
      weapon.parentType = this.type;
      return Number(weapon.id);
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
      if(super.clip)
      {
         super.clip._rotation = rotation;
      }
      this._mover.rotation = rotation;
   }
   function get rotation()
   {
      return Number(this._mover.rotation);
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
      return this._projectileHit;
   }
   function set projectileHit(projectileHit)
   {
      this._projectileHit = projectileHit;
   }
}
