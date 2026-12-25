class game.entities.SpiderManager
{
   static var spiderTraps = [];
   function SpiderManager()
   {
      this.Init();
   }
   function Init()
   {
      _root.camera.scene.sOEF.onEnterFrame = mx.utils.Delegate.create(this, game.entities.SpiderManager.CheckTraps);
   }
   static function AddSpiderTrap($spider, $trap) /*: 5 4 3 */
   {
      game.entities.SpiderManager.spiderTraps.push({spider: $spider, trap: $trap});
   }
   static function CheckTraps()
   {
      for(var _loc1_ = 0; _loc1_ < game.entities.SpiderManager.spiderTraps.length; _loc1_++)
      {
         if(game.entities.SpiderManager.spiderTraps[_loc1_].trap.hitTest(game.entities.EntityManager.player.char.avatar.hit))
         {
            game.entities.SpiderManager.spiderTraps[_loc1_].spider.SilkDown();
         }
         else
         {
            game.entities.SpiderManager.spiderTraps[_loc1_].spider.SilkUp();
         }
      }
   }
   static function RemoveSpiderTrap($spider)
   {
      for(var _loc1_ = 0; _loc1_ < game.entities.SpiderManager.spiderTraps.length; _loc1_++)
      {
         if(game.entities.SpiderManager.spiderTraps[_loc1_].spider == $spider)
         {
            game.entities.SpiderManager.spiderTraps[_loc1_].trap._visible = false;
            game.entities.SpiderManager.spiderTraps[_loc1_].spider.char._visible = false;
            game.entities.SpiderManager.spiderTraps.splice(_loc1_, 1);
         }
      }
   }
}
