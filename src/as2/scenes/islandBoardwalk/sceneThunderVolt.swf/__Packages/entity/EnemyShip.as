class entity.EnemyShip extends entity.Ship
{
   var lifespan = 10;
   var value = 100;
   var level = 1;
   var scale = 100;
   var dieing = false;
   var limitedLifespan = false;
   var limitedRange = false;
   var boss = false;
   function EnemyShip(container, x, y, asset) /*: 6 4 5 3 2 */
   {
      super(container, x, y, asset);
   }
   function setLevelColor(clip)
   {
      var _loc3_ = [16763904, 16737792, 10027008];
      var _loc2_ = _loc3_[this.level - 1];
      utils.ColorUtils.setClipColor(clip, _loc2_);
   }
}
