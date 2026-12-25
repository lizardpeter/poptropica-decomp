class entity.Spider extends entity.EnemyShip
{
   function Spider(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "spider";
   }
   function init()
   {
      super.init();
      super.__get__mover().__set__maxVelocity(3);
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
      super.__get__mover().rotateToPosition(this.target.__get__x(), this.target.__get__y());
      super.__get__mover().accelerateByRotation(1);
      super.update();
   }
}
