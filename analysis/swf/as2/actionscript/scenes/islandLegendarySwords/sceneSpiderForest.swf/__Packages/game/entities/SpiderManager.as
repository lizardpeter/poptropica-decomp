class game.entities.SpiderManager
{
   static var spiderTraps = [];
   function SpiderManager()
   {
      this.Init();
   }
   function Init()
   {
      _root.camera.scene.sOEF.onEnterFrame = mx.utils.Delegate.create(this,CheckTraps);
   }
   static function AddSpiderTrap($spider, $trap)
   {
      spiderTraps.push({spider:$spider,trap:$trap});
   }
   static function CheckTraps()
   {
      var _loc1_ = 0;
      while(_loc1_ < spiderTraps.length)
      {
         if(spiderTraps[_loc1_].trap.hitTest(game.entities.EntityManager.player.char.avatar.hit))
         {
            spiderTraps[_loc1_].spider.SilkDown();
         }
         else
         {
            spiderTraps[_loc1_].spider.SilkUp();
         }
         _loc1_ = _loc1_ + 1;
      }
   }
   static function RemoveSpiderTrap($spider)
   {
      var _loc1_ = 0;
      while(_loc1_ < spiderTraps.length)
      {
         if(spiderTraps[_loc1_].spider == $spider)
         {
            spiderTraps[_loc1_].trap._visible = false;
            spiderTraps[_loc1_].spider.char._visible = false;
            spiderTraps.splice(_loc1_,1);
         }
         _loc1_ = _loc1_ + 1;
      }
   }
}
