class entity.WeaponUpgrade extends entity.Item
{
   function WeaponUpgrade(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "weaponUpgrade";
   }
   function init()
   {
      super.init();
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      var _loc3_ = [100, 100, 125, 150];
      return _loc2_;
   }
   function update()
   {
      super.update();
   }
}
