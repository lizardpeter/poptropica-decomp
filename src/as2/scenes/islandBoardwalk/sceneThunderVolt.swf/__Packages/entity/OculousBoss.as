class entity.OculousBoss extends entity.Boss
{
   var _dir = -1;
   var _initX = 0;
   var _initY = 0;
   var _angry = false;
   function OculousBoss(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "oculous";
      trace("shooter :: triclops created");
   }
   function init()
   {
      super.__set__rotation(180);
      this.value = 75000;
      super.__get__mover().__set__maxVelocity(2.5);
      this.impactResistance = 0;
      this.impactDamage = 50;
      this.boss = true;
      this._gun1 = new entity.Projectile(this.projectileContainer, 0, 0, "bigBullet");
      this._gun1.__get__mover().__set__maxVelocity(10);
      this._gun1.color = 16724736;
      this._gun1.damage = 20;
      this._gun1.cooldown = 10;
      this._gun1.size = 100;
      this._gun1.origin = new flash.geom.Point(-60, -80);
      this._gun1.active = false;
      super.addWeapon(this._gun1);
      this._gun2 = new entity.Projectile(this.projectileContainer, 0, 0, "bigBullet");
      this._gun2.__get__mover().__set__maxVelocity(6);
      this._gun2.color = 16711680;
      this._gun2.damage = 25;
      this._gun2.cooldown = 12;
      this._gun2.origin = new flash.geom.Point(0, -20);
      this._gun2.size = 100;
      this._gun2.target = this.target;
      super.addWeapon(this._gun2);
      this._gun3 = new entity.Projectile(this.projectileContainer, 0, 0, "bigBullet");
      this._gun3.__get__mover().__set__maxVelocity(10);
      this._gun3.color = 16724736;
      this._gun3.damage = 20;
      this._gun3.cooldown = 10;
      this._gun3.origin = new flash.geom.Point(60, -80);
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
      super.__set__projectileHit(_loc2_.hit);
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
               this._gun2.__get__mover().__set__maxVelocity(10);
            }
            this.setEnterPoint();
            if(this._angry)
            {
               this.setEyePosition();
               super.__get__mover().setVelocityByRotation(6);
            }
            else
            {
               super.__get__mover().setVelocityByRotation(3);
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
               super.__get__mover().setVelocityByRotation(0);
            }
            break;
         case "attack":
            if(this._stateTimer > 100)
            {
               this._state = "retreat";
               this._stateTimer = 0;
               this.weaponsActive = false;
               super.__get__mover().setVelocityByRotation(-3);
            }
            break;
         case "retreat":
            if(Math.abs(this._initX - super.__get__x()) <= 10 && Math.abs(this._initY - super.__get__y()) <= 10)
            {
               super.__get__mover().setVelocityByRotation(0);
               this._state = "enter";
            }
            break;
         case "die":
            this.weaponsActive = false;
            utils.ColorUtils.setClipColor(super.__get__clip(), utils.ColorUtils.convertHexToRGB(this.damageColor));
            super.__get__mover().setVelocityByRotation(-0.5);
            break;
      }
      super.updateState();
   }
   function setEnterPoint()
   {
      var _loc3_ = 100;
      var _loc4_ = utils.Utils.pickRandomElement([new flash.geom.Point(this.sceneWidth * 0.5, -_loc3_), new flash.geom.Point(this.sceneWidth * 0.5, this.sceneHeight + _loc3_), new flash.geom.Point(-_loc3_, this.sceneHeight * 0.5), new flash.geom.Point(this.sceneWidth + _loc3_, this.sceneHeight * 0.5)]);
      this.setDirectionFromPosition(_loc4_.x, _loc4_.y);
      this._initX = super.__set__x(_loc4_.x);
      this._initY = super.__set__y(_loc4_.y);
   }
   function setEyePosition()
   {
      var _loc3_ = utils.Utils.pickRandomElement(["triangle", "straight", "side"]);
      switch(_loc3_)
      {
         case "triangle":
            super.__get__clip().eye1._x = -28;
            super.__get__clip().eye1._y = 20;
            super.__get__clip().eye2._x = 0;
            super.__get__clip().eye2._y = -28;
            super.__get__clip().eye3._x = 28;
            super.__get__clip().eye3._y = 20;
            break;
         case "straight":
            super.__get__clip().eye1._x = 0;
            super.__get__clip().eye1._y = -32;
            super.__get__clip().eye2._x = 0;
            super.__get__clip().eye2._y = 4;
            super.__get__clip().eye3._x = 0;
            super.__get__clip().eye3._y = 40;
            break;
         case "side":
            super.__get__clip().eye1._x = -34;
            super.__get__clip().eye1._y = 0;
            super.__get__clip().eye2._x = 0;
            super.__get__clip().eye2._y = 0;
            super.__get__clip().eye3._x = 34;
            super.__get__clip().eye3._y = 0;
            break;
      }
      this._gun1.origin.x = super.__get__clip().eye1._x;
      this._gun1.origin.y = super.__get__clip().eye1._y;
      this._gun2.origin.x = super.__get__clip().eye2._x;
      this._gun2.origin.y = super.__get__clip().eye2._y;
      this._gun3.origin.x = super.__get__clip().eye3._x;
      this._gun3.origin.y = super.__get__clip().eye3._y;
   }
   function setDirectionFromPosition(x, y) /*: 5 4 3 */
   {
      if(x > this.sceneWidth)
      {
         super.__set__rotation(-90);
      }
      else if(x < 0)
      {
         super.__set__rotation(90);
      }
      else if(y > this.sceneHeight)
      {
         super.__set__rotation(0);
      }
      else if(y < 0)
      {
         super.__set__rotation(180);
      }
      trace("shooter direction : " + [x, y, super.__get__clip()._rotation]);
   }
}
