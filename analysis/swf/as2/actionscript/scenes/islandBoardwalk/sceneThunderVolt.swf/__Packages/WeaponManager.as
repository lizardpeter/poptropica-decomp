class WeaponManager extends entity.EntityManager
{
   var width = 0;
   var height = 0;
   function WeaponManager(container, base)
   {
      super(container,base);
   }
   function create(x, y, rotation, data)
   {
      var _loc3_;
      if(data.type == "rock")
      {
         _loc3_ = new entity.Rock(super.container,x,y);
      }
      else
      {
         _loc3_ = new entity.Projectile(super.container,x,y);
      }
      super.add(_loc3_);
      _loc3_.mover.maxVelocity = entity.Projectile(data).mover.maxVelocity;
      _loc3_.rotationOffset = data.rotationOffset;
      if(data.level)
      {
         _loc3_.source = data.source;
         _loc3_.parentType = data.parentType;
         _loc3_.target = data.target;
         this.setWeaponLevel(_loc3_,Number(data.level));
      }
      else
      {
         this.sync(data,_loc3_);
      }
      _loc3_.init();
      _loc3_.rotation = rotation + _loc3_.rotationOffset;
      if(_loc3_.target != null)
      {
         _loc3_.mover.snapRotationToPosition(_loc3_.target.x,_loc3_.target.y);
         _loc3_.mover.setVelocityByRotation(_loc3_.mover.maxVelocity);
      }
      else
      {
         _loc3_.mover.setVelocityByRotation(_loc3_.mover.maxVelocity);
      }
      return _loc3_;
   }
   function activateWeapon(entity)
   {
      var _loc7_ = entity.weapons.getElementsWithPropertyValue(0,"active",true);
      var _loc3_;
      var _loc6_;
      var _loc5_;
      if(_loc7_.length > 0)
      {
         _loc6_ = _loc7_.length;
         while(_loc6_-- > 0)
         {
            _loc3_ = _loc7_[_loc6_];
            if(_loc3_.wait <= 0)
            {
               _loc3_.wait = _loc3_.cooldown;
               if(_loc3_.muzzleFlash != null && !entity.clip.muzzleFlash)
               {
                  _loc5_ = entity.clip.attachMovie(_loc3_.muzzleFlash,"muzzleFlash",entity.clip.getNextHighestDepth());
                  if(!utils.Utils.isNull(_loc3_.color))
                  {
                     utils.ColorUtils.setClipColor(_loc5_,utils.ColorUtils.convertHexToRGB(_loc3_.color));
                  }
               }
               if(_loc3_.fireDelay)
               {
                  _global.setTimeout(Delegate.create(this,this.fireWeapon,_loc3_,entity),_loc3_.fireDelay);
               }
               else
               {
                  this.fireWeapon(_loc3_,entity);
               }
            }
         }
      }
   }
   function fireWeapon(weapon, entity)
   {
      var _loc2_ = weapon.origin.clone();
      entity.clip.localToGlobal(_loc2_);
      this.create(_loc2_.x - com.poptropica.models.PopModelConst.gameplayX,_loc2_.y - com.poptropica.models.PopModelConst.gameplayY,entity.rotation,weapon);
   }
   function setWeaponsLevel(weapons, level)
   {
      var _loc3_;
      var _loc2_;
      if(weapons.getTotalGroupElements(0) > 0)
      {
         _loc3_ = weapons.getAllElements();
         _loc2_ = _loc3_.length;
         while(_loc2_-- > 0)
         {
            this.setWeaponLevel(_loc3_[_loc2_],level);
         }
      }
   }
   function setWeaponLevel(weapon, level)
   {
      var _loc8_ = [100,200,100,125,100,125];
      var _loc5_ = [52428,12320753,52428,11915513,7838964,13163773];
      var _loc11_ = ["bullet","bullet","bigBullet","bigBullet","heroLaser","heroLaser"];
      var _loc6_ = [8,11,13,15,5,6];
      var _loc3_ = [6,5,6,5,15,12];
      var _loc7_ = [null,null,null,null,"heroLaserBlast","heroLaserBlast"];
      var _loc9_ = [0,0,0,0,325,325];
      var _loc10_ = [new flash.geom.Point(0,-25),new flash.geom.Point(0,-25),new flash.geom.Point(0,-25),new flash.geom.Point(0,-25),new flash.geom.Point(0,-65),new flash.geom.Point(0,-88)];
      var _loc4_ = [false,false,false,false,true,true];
      weapon.level = level;
      weapon.size = _loc8_[level - 1];
      weapon.color = _loc5_[level - 1];
      weapon.damage = _loc6_[level - 1];
      if(weapon.secondary)
      {
         weapon.cooldown = _loc3_[level - 1] * 2;
      }
      else
      {
         weapon.cooldown = _loc3_[level - 1];
      }
      weapon.asset = _loc11_[level - 1];
      weapon.origin = _loc10_[level - 1];
      weapon.muzzleFlash = _loc7_[level - 1];
      weapon.fireDelay = _loc9_[level - 1];
      weapon.unstoppable = _loc4_[level - 1];
   }
   function sync(source, target)
   {
      var _loc3_ = ["size","color","damage","cooldown","asset","origin","muzzleFlash","fireDelay","unstoppable","active","target","source","parentType"];
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         _loc2_ = _loc3_[_loc1_];
         target[_loc2_] = source[_loc2_];
         _loc1_ = _loc1_ + 1;
      }
   }
   function update()
   {
      var _loc5_ = super.entities.getAllElements();
      var _loc3_;
      var _loc4_ = _loc5_.length;
      while(_loc4_-- > 0)
      {
         _loc3_ = _loc5_[_loc4_];
         _loc3_.update();
         if(utils.Utils.outOfBounds(_loc3_.x,_loc3_.y,this.width,this.height))
         {
            super.remove(_loc3_);
         }
      }
   }
   function checkHits(ship)
   {
      var _loc10_;
      var _loc9_;
      var _loc7_ = 15;
      var _loc8_ = 30;
      var _loc6_ = super.entities.getAllElements();
      var _loc3_;
      var _loc5_ = _loc6_.length;
      while(_loc5_-- > 0)
      {
         _loc3_ = _loc6_[_loc5_];
         if(_loc3_.lifespan >= 1 && _loc3_.source != ship.id && _loc3_.parentType != ship.type)
         {
            if(ship.projectileBarrier && _loc3_.lastDeflector != ship.id)
            {
               if(_loc3_.clip.hitTest(ship.projectileBarrier))
               {
                  _loc3_.lastDeflector = ship.id;
                  _loc3_.mover.velocity.y = - _loc3_.mover.velocity.y;
                  if(_loc3_.mover.velocity.length != 0)
                  {
                     if(_loc3_.mover.velocity.x > 0)
                     {
                        _loc3_.mover.rotation += 145 * (_loc3_.mover.velocity.y / _loc3_.mover.velocity.length);
                     }
                     else
                     {
                        _loc3_.mover.rotation -= 145 * (_loc3_.mover.velocity.y / _loc3_.mover.velocity.length);
                     }
                  }
                  return null;
               }
            }
            if(ship.preciseHitTest)
            {
               if(CollisionDetection.checkForCollision(_loc3_.clip,ship.projectileHit))
               {
                  this.projectileHit(_loc3_);
                  return _loc3_;
               }
            }
            else if(_loc3_.clip.hitTest(ship.projectileHit))
            {
               this.projectileHit(_loc3_);
               return _loc3_;
            }
         }
      }
      return null;
   }
   function projectileHit(projectile)
   {
      if(!projectile.unstoppable)
      {
         super.remove(projectile);
      }
   }
}
