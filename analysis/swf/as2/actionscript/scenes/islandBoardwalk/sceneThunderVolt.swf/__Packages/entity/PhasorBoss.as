class entity.PhasorBoss extends entity.Boss
{
   var _beam;
   var _gun1;
   var _rock;
   var _seeker;
   var _state;
   var _stateTimer;
   var boss;
   var damageColor;
   var explosionMagnitude;
   var impactDamage;
   var impactResistance;
   var preciseHitTest;
   var projectileContainer;
   var sceneWidth;
   var target;
   var type;
   var value;
   var weaponsActive;
   var _weaponDir = 1;
   var _weaponRotateRate = 2;
   var _rockCounter = 0;
   var _stateTime = 0;
   function PhasorBoss(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "phasor";
      trace("shooter :: creating spynor " + arguments);
   }
   function init()
   {
      super.rotation = -90;
      this.explosionMagnitude = 100;
      this.value = 100000;
      super.mover.rotationFriction = 0.9;
      super.mover.friction = 0.95;
      super.mover.rotationAcceleration = 0.25;
      super.mover.acceleration = 0.2;
      super.mover.maxVelocity = 2.5;
      this.impactResistance = 0;
      this.impactDamage = 50;
      this.boss = true;
      this._gun1 = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      this._gun1.mover.maxVelocity = 6;
      this._gun1.color = 16724736;
      this._gun1.damage = 15;
      this._gun1.cooldown = 7;
      this._gun1.size = 100;
      this._gun1.origin = new flash.geom.Point(0,25);
      this._gun1.active = false;
      super.addWeapon(this._gun1);
      this._seeker = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      this._seeker.mover.maxVelocity = 6;
      this._seeker.color = 16711680;
      this._seeker.damage = 25;
      this._seeker.cooldown = 30;
      this._seeker.size = 125;
      this._seeker.origin = new flash.geom.Point(0,25);
      this._seeker.active = false;
      this._seeker.target = this.target;
      super.addWeapon(this._seeker);
      this._rock = new entity.Rock(this.projectileContainer,0,0,"rock1");
      this._rock.mover.maxVelocity = 10;
      this._rock.rotationOffset = -90;
      this._rock.damage = 20;
      this._rock.cooldown = 30;
      this._rock.size = 100;
      this._rock.origin = new flash.geom.Point(240,-320);
      this._rock.active = false;
      super.addWeapon(this._rock);
      this._beam = new entity.Projectile(this.projectileContainer,0,0,"beam");
      this._beam.mover.maxVelocity = 20;
      this._beam.color = 16724736;
      this._beam.damage = 50;
      this._beam.cooldown = 2;
      this._beam.size = 800;
      this._beam.origin = new flash.geom.Point(0,-60);
      this._beam.active = false;
      super.addWeapon(this._beam);
      this.preciseHitTest = true;
      this.weaponsActive = true;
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
      super.projectileHit = _loc2_.hit;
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
            super.mover.velocity.x = -0.5;
            if(super.x <= this.sceneWidth - 135)
            {
               super.x = this.sceneWidth - 135;
               this._state = "preAttack";
               this._stateTimer = 0;
               super.mover.velocity.x = 0;
            }
            super.mover.updatePosition();
            this._rock.active = true;
            break;
         case "preBlast":
            if(this._stateTimer > 50)
            {
               this._beam.active = true;
               this._beam.size = 100;
               this._state = "blast";
               this._stateTimer = 0;
               this._stateTime = 140;
               if(super.condition < 0.4)
               {
                  this._stateTime = 100;
               }
            }
            break;
         case "preAttack":
            if(this._stateTimer > 25)
            {
               this._gun1.active = true;
               this._state = "attack";
               this._stateTimer = 0;
               this._stateTime = 240;
               if(super.condition < 0.4)
               {
                  this._stateTime = 100;
               }
            }
            break;
         case "preSeeker":
            if(this._stateTimer > 25)
            {
               this._seeker.active = true;
               this._state = "seeker";
               this._stateTimer = 0;
               this._stateTime = 240;
               if(super.condition < 0.4)
               {
                  this._stateTime = 100;
               }
            }
            break;
         case "seeker":
            if(this._stateTimer > this._stateTime)
            {
               this.nextAttack();
            }
            break;
         case "blast":
            if(this._stateTimer > this._stateTime)
            {
               this._beam.size -= 20;
               if(this._beam.size <= 0)
               {
                  this.nextAttack();
               }
            }
            else if(this._beam.size < 800)
            {
               this._beam.size += 10;
            }
            break;
         case "attack":
            this._gun1.rotationOffset += this._weaponRotateRate * this._weaponDir;
            if(this._gun1.rotationOffset > 60 && this._weaponDir > 0)
            {
               this._weaponDir = -1;
            }
            else if(this._gun1.rotationOffset < -60 && this._weaponDir < 0)
            {
               this._weaponDir = 1;
            }
            if(this._stateTimer > this._stateTime)
            {
               this.nextAttack();
            }
            break;
         case "die":
            this.weaponsActive = false;
            super.mover.velocity.x = 0.5;
            super.mover.updatePosition();
            utils.ColorUtils.setClipColor(super.clip,utils.ColorUtils.convertHexToRGB(this.damageColor));
      }
      this.updateRocks();
      super.updateState();
   }
   function nextAttack()
   {
      this._gun1.active = false;
      this._seeker.active = false;
      this._beam.active = false;
      this._stateTimer = 0;
      this._state = utils.Utils.pickRandomElement(["preAttack","preSeeker","preBlast"]);
   }
   function updateRocks()
   {
      if(this._rock.active)
      {
         if(this._rockCounter > this._rock.cooldown)
         {
            this._rockCounter = 0;
            this._rock.origin.y = utils.Utils.getRandomNumber(-500,-100);
            this._rock.asset = utils.Utils.pickRandomElement(["rock1","rock2","rock3"]);
            this._rock.cooldown = utils.Utils.getRandomNumber(5,80,Math.floor);
         }
         else
         {
            this._rockCounter = this._rockCounter + 1;
         }
      }
   }
}
