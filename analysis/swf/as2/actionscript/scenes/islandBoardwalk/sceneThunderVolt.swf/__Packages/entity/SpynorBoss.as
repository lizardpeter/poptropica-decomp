class entity.SpynorBoss extends entity.Boss
{
   var _gun1;
   var _patrolTarget;
   var _state;
   var _stateTimer;
   var boss;
   var brother;
   var damageColor;
   var flipped;
   var health;
   var impactDamage;
   var impactResistance;
   var projectileBarrier;
   var projectileContainer;
   var sceneHeight;
   var sceneWidth;
   var target;
   var type;
   var value;
   var weaponsActive;
   var _initX = 0;
   var _initY = 0;
   var _bounceVelocity = 4;
   function SpynorBoss(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "spynor";
      trace("shooter :: creating spynor " + arguments);
   }
   function init()
   {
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
      this._gun1.mover.maxVelocity = 10;
      this._gun1.color = 16724736;
      this._gun1.damage = 20;
      this._gun1.cooldown = 20;
      this._gun1.size = 100;
      this._gun1.origin = new flash.geom.Point(0,-40);
      super.addWeapon(this._gun1);
      super.init();
      if(this.flipped)
      {
         super.rotation = 180;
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
      super.projectileHit = _loc3_.hit;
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
            super.mover.velocity.x = this._bounceVelocity;
            super.mover.velocity.y = this._bounceVelocity;
            this._state = "bounce";
            this._stateTimer = 0;
            this.weaponsActive = true;
            break;
         case "separate":
            this._patrolTarget = new flash.geom.Point(-100,this.sceneHeight + 100);
            if(this.flipped)
            {
               this._patrolTarget = new flash.geom.Point(this.sceneWidth + 100,this.sceneHeight + 100);
            }
            this._gun1.mover.maxVelocity = 8;
            this._gun1.color = 16724736;
            this._gun1.damage = 10;
            this._gun1.cooldown = 36;
            this._gun1.size = 100;
            this._gun1.origin = new flash.geom.Point(0,-40);
            this._gun1.target = this.target;
            this._stateTimer = 0;
            this._state = "patrol";
            break;
         case "patrol":
            super.mover.accelerateByRotation(super.mover.acceleration);
            super.mover.rotateToPosition(this._patrolTarget.x,this._patrolTarget.y);
            super.mover.applyFriction();
            super.mover.updatePosition();
            if(this._stateTimer > 100)
            {
               this._stateTimer = 0;
               this._state = "follow";
            }
            break;
         case "follow":
            super.mover.accelerateByRotation(super.mover.acceleration);
            super.mover.rotateToPosition(this.target.x,this.target.y);
            super.mover.applyFriction();
            super.mover.updatePosition();
            if(this._stateTimer > 240)
            {
               this._stateTimer = 0;
               this._state = "patrol";
            }
            break;
         case "connect":
            break;
         case "bounce":
            if(super.x > this.sceneWidth)
            {
               super.mover.velocity.x = - this._bounceVelocity;
            }
            else if(super.x < 0)
            {
               super.mover.velocity.x = this._bounceVelocity;
            }
            if(super.y > this.sceneHeight)
            {
               super.mover.velocity.y = - this._bounceVelocity;
            }
            else if(super.y < 0)
            {
               super.mover.velocity.y = this._bounceVelocity;
            }
            if(this.health < 250)
            {
               this._state = "separate";
               this.brother.state = "separate";
            }
            break;
         case "die":
            this.weaponsActive = false;
            utils.ColorUtils.setClipColor(super.clip,utils.ColorUtils.convertHexToRGB(this.damageColor));
      }
      super.updateState();
   }
   function setEnterPoint()
   {
      var _loc3_ = 100;
      var _loc4_ = utils.Utils.pickRandomElement([new flash.geom.Point(this.sceneWidth * 0.5,- _loc3_),new flash.geom.Point(this.sceneWidth * 0.5,this.sceneHeight + _loc3_),new flash.geom.Point(- _loc3_,this.sceneHeight * 0.5),new flash.geom.Point(this.sceneWidth + _loc3_,this.sceneHeight * 0.5)]);
      this.setDirectionFromPosition(_loc4_.x,_loc4_.y);
      this._initX = super.x = _loc4_.x;
      this._initY = super.y = _loc4_.y;
   }
   function setDirectionFromPosition(x, y)
   {
      if(x > this.sceneWidth)
      {
         super.rotation = -90;
      }
      else if(x < 0)
      {
         super.rotation = 90;
      }
      else if(y > this.sceneHeight)
      {
         super.rotation = 0;
      }
      else if(y < 0)
      {
         super.rotation = 180;
      }
      trace("shooter direction : " + [x,y,super.clip._rotation]);
   }
}
