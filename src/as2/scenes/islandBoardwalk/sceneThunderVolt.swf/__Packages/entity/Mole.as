class entity.Mole extends entity.EnemyShip
{
   function Mole(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "mole";
   }
   function init()
   {
      super.init();
      super.__get__mover().counter = 1.6;
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      var _loc3_ = [100, 100, 125, 150];
      super.setLevelColor(_loc2_.art.color);
      return _loc2_;
   }
   function update()
   {
      super.__get__mover().setVelocityByRotation(6);
      super.update();
   }
}
