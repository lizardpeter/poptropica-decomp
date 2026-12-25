class entity.Spiral extends entity.EnemyShip
{
   var level;
   var projectileContainer;
   var target;
   var type;
   var weaponsActive;
   var offset = 0;
   function Spiral(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "spiral";
   }
   function init()
   {
      var _loc4_ = Math.random();
      var _loc3_;
      if(this.level == 2 && _loc4_ > 0.9 || this.level == 3 && _loc4_ > 0.7)
      {
         _loc3_ = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
         _loc3_.mover.maxVelocity = 6;
         _loc3_.color = 16711680;
         _loc3_.damage = 10;
         _loc3_.cooldown = 45;
         _loc3_.origin = new flash.geom.Point(0,0);
         _loc3_.target = this.target;
         super.addWeapon(_loc3_);
         this.weaponsActive = true;
      }
      super.init();
      super.mover.counter = 1.6;
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      super.setLevelColor(_loc2_.movement.art.color);
      return _loc2_;
   }
   function update()
   {
      super.clip.movement._rotation += 10;
      super.mover.setVelocityByRotation(4);
      super.mover.addSineMovementToVelocity(3,0.1,undefined,this.offset);
      super.update();
   }
}
