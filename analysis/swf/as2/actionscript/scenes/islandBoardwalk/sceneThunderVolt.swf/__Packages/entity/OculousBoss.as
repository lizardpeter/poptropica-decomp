class entity.OculousBoss extends entity.Boss
{
   var _gun1;
   var _gun2;
   var _gun3;
   var _state;
   var _stateTimer;
   var boss;
   var damageColor;
   var health;
   var impactDamage;
   var impactResistance;
   var projectileContainer;
   var sceneHeight;
   var sceneWidth;
   var target;
   var type;
   var value;
   var weaponsActive;
   var _dir = -1;
   var _initX = 0;
   var _initY = 0;
   var _angry = false;
   function OculousBoss(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "oculous";
      trace("shooter :: triclops created");
   }
   function init()
   {
      super.rotation = 180;
      this.value = 75000;
      super.mover.maxVelocity = 2.5;
      this.impactResistance = 0;
      this.impactDamage = 50;
      this.boss = true;
      this._gun1 = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      this._gun1.mover.maxVelocity = 10;
      this._gun1.color = 16724736;
      this._gun1.damage = 20;
      this._gun1.cooldown = 10;
      this._gun1.size = 100;
      this._gun1.origin = new flash.geom.Point(-60,-80);
      this._gun1.active = false;
      super.addWeapon(this._gun1);
      this._gun2 = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      this._gun2.mover.maxVelocity = 6;
      this._gun2.color = 16711680;
      this._gun2.damage = 25;
      this._gun2.cooldown = 12;
      this._gun2.origin = new flash.geom.Point(0,-20);
      this._gun2.size = 100;
      this._gun2.target = this.target;
      super.addWeapon(this._gun2);
      this._gun3 = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      this._gun3.mover.maxVelocity = 10;
      this._gun3.color = 16724736;
      this._gun3.damage = 20;
      this._gun3.cooldown = 10;
      this._gun3.origin = new flash.geom.Point(60,-80);
      this._gun3.size = 100;
      this._gun3.active = false;
      super.addWeapon(this._gun3);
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
            if(!this._angry && this.health <= 500)
            {
               this._angry = true;
               this._gun1.active = true;
               this._gun3.active = true;
               this._gun2.color = 16724736;
               this._gun2.cooldown = 9;
               this._gun2.damage = 20;
               this._gun2.size = 125;
               this.damageColor = 16724736;
               this._gun2.mover.maxVelocity = 10;
            }
            this.setEnterPoint();
            if(this._angry)
            {
               this.setEyePosition();
               super.mover.setVelocityByRotation(6);
            }
            else
            {
               super.mover.setVelocityByRotation(3);
            }
            this._state = "approach";
            this._stateTimer = 0;
            break;
         case "approach":
            if(!this._angry && this._stateTimer > 30 || this._angry && this._stateTimer > 25)
            {
               this._state = "attack";
               this._stateTimer = 0;
               this.weaponsActive = true;
               super.mover.setVelocityByRotation(0);
            }
            break;
         case "attack":
            if(this._stateTimer > 100)
            {
               this._state = "retreat";
               this._stateTimer = 0;
               this.weaponsActive = false;
               super.mover.setVelocityByRotation(-3);
            }
            break;
         case "retreat":
            if(Math.abs(this._initX - super.x) <= 10 && Math.abs(this._initY - super.y) <= 10)
            {
               super.mover.setVelocityByRotation(0);
               this._state = "enter";
            }
            break;
         case "die":
            this.weaponsActive = false;
            utils.ColorUtils.setClipColor(super.clip,utils.ColorUtils.convertHexToRGB(this.damageColor));
            super.mover.setVelocityByRotation(-0.5);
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
   function setEyePosition()
   {
      var _loc3_ = utils.Utils.pickRandomElement(["triangle","straight","side"]);
      switch(_loc3_)
      {
         case "triangle":
            super.clip.eye1._x = -28;
            super.clip.eye1._y = 20;
            super.clip.eye2._x = 0;
            super.clip.eye2._y = -28;
            super.clip.eye3._x = 28;
            super.clip.eye3._y = 20;
            break;
         case "straight":
            super.clip.eye1._x = 0;
            super.clip.eye1._y = -32;
            super.clip.eye2._x = 0;
            super.clip.eye2._y = 4;
            super.clip.eye3._x = 0;
            super.clip.eye3._y = 40;
            break;
         case "side":
            super.clip.eye1._x = -34;
            super.clip.eye1._y = 0;
            super.clip.eye2._x = 0;
            super.clip.eye2._y = 0;
            super.clip.eye3._x = 34;
            super.clip.eye3._y = 0;
      }
      this._gun1.origin.x = super.clip.eye1._x;
      this._gun1.origin.y = super.clip.eye1._y;
      this._gun2.origin.x = super.clip.eye2._x;
      this._gun2.origin.y = super.clip.eye2._y;
      this._gun3.origin.x = super.clip.eye3._x;
      this._gun3.origin.y = super.clip.eye3._y;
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
