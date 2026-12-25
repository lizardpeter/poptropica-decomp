class game.util.FromPlayer
{
   function FromPlayer()
   {
   }
   static function Distance($object)
   {
      var _loc2_ = Math.sqrt(($object._x - game.entities.EntityManager.player.char._x) * ($object._x - game.entities.EntityManager.player.char._x) + ($object._y - game.entities.EntityManager.player.char._y) * ($object._y - game.entities.EntityManager.player.char._y));
      return _loc2_;
   }
   static function XDistance($object)
   {
      return Math.abs($object._x - game.entities.EntityManager.player.char._x);
   }
   static function YDistance($object)
   {
      return Math.abs($object._y - game.entities.EntityManager.player.char._y);
   }
}
