class entity.TriclopsBoss extends entity.Boss
{
   var _state;
   var _stateTimer;
   var boss;
   var damageColor;
   var impactDamage;
   var impactResistance;
   var projectileContainer;
   var target;
   var type;
   var value;
   var weaponsActive;
   var _dir = -1;
   var _preRamX = 0;
   var _preRamY = 0;
   function TriclopsBoss(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "triclops";
   }
   function init()
   {
      super.rotation = 180;
      this.value = 10000;
      super.mover.maxVelocity = 2.5;
      this.impactResistance = 0;
      this.impactDamage = 50;
      this.boss = true;
      var _loc5_ = new entity.Projectile(this.projectileContainer,0,0,"bullet");
      _loc5_.mover.maxVelocity = 4;
      _loc5_.color = 16711680;
      _loc5_.damage = 10;
      _loc5_.cooldown = 28;
      _loc5_.size = 200;
      _loc5_.origin = new flash.geom.Point(-60,-80);
      super.addWeapon(_loc5_);
      var _loc4_ = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      _loc4_.mover.maxVelocity = 5;
      _loc4_.color = 16711680;
      _loc4_.damage = 20;
      _loc4_.cooldown = 30;
      _loc4_.origin = new flash.geom.Point(0,-20);
      _loc4_.target = this.target;
      super.addWeapon(_loc4_);
      var _loc3_ = new entity.Projectile(this.projectileContainer,0,0,"bullet");
      _loc3_.mover.maxVelocity = 4;
      _loc3_.color = 16711680;
      _loc3_.damage = 10;
      _loc3_.cooldown = 28;
      _loc3_.origin = new flash.geom.Point(60,-80);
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
      trace("shooter :: triclops : " + _loc2_ + " : " + super.x + "," + super.y);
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
            super.mover.setVelocityByRotation(1);
            if(this._stateTimer > 200)
            {
               this._state = "attack";
               this._stateTimer = 0;
               this.weaponsActive = true;
               super.mover.setVelocityByRotation(0);
            }
            break;
         case "attack":
            if(this._stateTimer > 240)
            {
               this._preRamX = Number(super.x);
               this._preRamY = Number(super.y);
               this._state = "preRam";
               this._stateTimer = 0;
               this.weaponsActive = false;
               super.mover.setVelocityByRotation(0);
               super.mover.velocity.y = -3;
            }
            else
            {
               if(super.x > 540 && this._dir > 0)
               {
                  this._dir = -1;
               }
               else if(super.x < 100 && this._dir < 0)
               {
                  this._dir = 1;
               }
               super.mover.velocity.x = this._dir * super.mover.maxVelocity;
            }
            break;
         case "preRam":
            if(this._stateTimer > 20)
            {
               this._state = "ram";
               this._stateTimer = 0;
               super.mover.setVelocityByTargetPosition(17,this.target.x,this.target.y);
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
            super.mover.setVelocityByTargetPosition(10,this._preRamX,this._preRamY);
            if(Math.abs(this._preRamX - super.x) <= 10 && Math.abs(this._preRamY - super.y) <= 10)
            {
               this._state = "attack";
               super.x = this._preRamX;
               super.y = this._preRamY;
               this._stateTimer = 0;
               this.weaponsActive = true;
               super.mover.setVelocityByRotation(0);
            }
            break;
         case "exit":
            super.mover.setVelocityByRotation(5);
            break;
         case "die":
            this.weaponsActive = false;
            utils.ColorUtils.setClipColor(super.clip,utils.ColorUtils.convertHexToRGB(this.damageColor));
            if(super.x > 420 && this._dir > 0)
            {
               this._dir = -1;
            }
            else if(super.x < 220 && this._dir < 0)
            {
               this._dir = 1;
            }
            super.mover.velocity.x = this._dir * super.mover.maxVelocity;
            super.mover.velocity.y = 2;
      }
      super.updateState();
   }
}
