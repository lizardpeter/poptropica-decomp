class entity.Lizard extends entity.EnemyShip
{
   var level;
   var projectileContainer;
   var target;
   var type;
   var weaponsActive;
   var offset = 0;
   var _state = "enter";
   var _stateTimer = 0;
   function Lizard(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "spiral";
   }
   function init()
   {
      var _loc4_ = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      var _loc3_ = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
      var _loc6_ = [16763904,16737792,10027008];
      var _loc5_ = [3,5,8];
      _loc4_.mover.maxVelocity = _loc5_[this.level - 1];
      _loc3_.mover.maxVelocity = _loc5_[this.level - 1];
      _loc4_.color = _loc6_[this.level - 1];
      _loc3_.color = _loc6_[this.level - 1];
      _loc4_.damage = 10 * this.level;
      _loc3_.damage = 10 * this.level;
      _loc4_.cooldown = 17;
      _loc3_.cooldown = 17;
      _loc4_.origin = new flash.geom.Point(-15,-20);
      _loc3_.origin = new flash.geom.Point(15,-20);
      super.addWeapon(_loc4_);
      super.addWeapon(_loc3_);
      super.init();
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      super.setLevelColor(_loc2_.art.color);
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      return _loc2_;
   }
   function update()
   {
      super.update();
      this.updateState();
   }
   function updateState()
   {
      switch(this._state)
      {
         case "enter":
            super.mover.setVelocityByRotation(8);
            super.mover.rotateToPosition(this.target.x,this.target.y);
            if(this._stateTimer > 13)
            {
               this._state = "attack";
               this._stateTimer = 0;
               this.weaponsActive = true;
               super.mover.setVelocityByRotation(0);
            }
            break;
         case "attack":
            super.mover.rotateToPosition(this.target.x,this.target.y);
            if(this._stateTimer > 150)
            {
               this._state = "exit";
               this._stateTimer = 0;
               this.weaponsActive = false;
            }
            break;
         case "exit":
            super.mover.setVelocityByRotation(5);
      }
      this._stateTimer = this._stateTimer + 1;
   }
}
