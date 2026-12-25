class entity.Snake extends entity.EnemyShip
{
   var _nextTarget;
   var _previousSegment;
   var childSegment;
   var dispatchEvent;
   var health;
   var level;
   var projectileContainer;
   var target;
   var type;
   var weaponsActive;
   function Snake(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "snake";
   }
   function die()
   {
      if(this.childSegment != null)
      {
         this.childSegment.delayDie();
      }
      this.childSegment = null;
      super.die();
   }
   function destroy()
   {
      super.destroy();
   }
   function init()
   {
      var _loc6_;
      var _loc5_;
      var _loc4_;
      if(this.level >= 2)
      {
         _loc6_ = [16763904,16737792,10027008];
         _loc5_ = [5,6,8];
         _loc4_ = new entity.Projectile(this.projectileContainer,0,0,"bigBullet");
         _loc4_.mover.maxVelocity = _loc5_[this.level - 1];
         _loc4_.color = _loc6_[this.level - 1];
         _loc4_.damage = 5 * this.level;
         _loc4_.cooldown = 40;
         _loc4_.origin = new flash.geom.Point(0,-15);
         _loc4_.target = this.target;
         super.addWeapon(_loc4_);
         this.weaponsActive = true;
      }
      super.init();
      var _loc3_ = 25;
      var _loc7_ = this.add(super.x,super.y,"segment" + this.level,_loc3_,false);
      this.add(super.x,super.y,"segment" + this.level,_loc3_,false);
      this.add(super.x,super.y,"segment" + this.level,_loc3_,false);
      this.add(super.x,super.y,"segment" + this.level,_loc3_,false);
      this.add(super.x,super.y,"segment" + this.level,_loc3_,false);
      this.add(super.x,super.y,"segment" + this.level,_loc3_,false);
      this.add(super.x,super.y,"segment" + this.level,_loc3_,false);
      this.add(super.x,super.y,"tail" + this.level,_loc3_,false);
      super.clip.swapDepths(_loc7_.clip);
      this._previousSegment = null;
      super.mover.maxVelocity = 5;
   }
   function update()
   {
      super.mover.rotateToPosition(this.target.x,this.target.y);
      super.mover.accelerateByRotation(0.25);
      super.update();
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      var _loc3_ = [100,100,150,200];
      super.setLevelColor(_loc2_.art.color);
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      return _loc2_;
   }
   function add(x, y, asset, size, intersection)
   {
      var _loc3_ = new entity.SnakeSegment(super.container,x,y,asset);
      if(this._nextTarget == undefined)
      {
         this._nextTarget = super.mover;
         this.childSegment = _loc3_;
      }
      else
      {
         this._previousSegment.childSegment = _loc3_;
      }
      this._previousSegment = _loc3_;
      _loc3_.target = this._nextTarget;
      _loc3_.intersection = intersection;
      _loc3_.size = size * this.level * 0.75;
      _loc3_.level = this.level;
      _loc3_.health = this.health * this.level * 0.5;
      _loc3_.init();
      this.dispatchEvent({type:"AddEntityToGroup",entity:_loc3_});
      this._nextTarget = _loc3_.mover;
      return _loc3_;
   }
}
