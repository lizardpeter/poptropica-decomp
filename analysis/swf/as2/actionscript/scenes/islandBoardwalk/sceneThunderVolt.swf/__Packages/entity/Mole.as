class entity.Mole extends entity.EnemyShip
{
   var type;
   function Mole(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "mole";
   }
   function init()
   {
      super.init();
      super.mover.counter = 1.6;
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      var _loc3_ = [100,100,125,150];
      super.setLevelColor(_loc2_.art.color);
      return _loc2_;
   }
   function update()
   {
      super.mover.setVelocityByRotation(6);
      super.update();
   }
}
