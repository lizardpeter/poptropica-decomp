class entity.Spider extends entity.EnemyShip
{
   var target;
   var type;
   function Spider(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "spider";
   }
   function init()
   {
      super.init();
      super.mover.maxVelocity = 3;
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
      super.mover.rotateToPosition(this.target.x,this.target.y);
      super.mover.accelerateByRotation(1);
      super.update();
   }
}
