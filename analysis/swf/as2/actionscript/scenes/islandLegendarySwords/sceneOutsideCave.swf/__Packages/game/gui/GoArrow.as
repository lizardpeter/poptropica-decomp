class game.gui.GoArrow
{
   var _x;
   var _y;
   function GoArrow()
   {
   }
   static function Go($direction)
   {
      var _loc3_;
      switch($direction)
      {
         case "right":
            _loc3_ = _root.camera.scene.attachMovie("GoRight",String("goArrow" + random(9999)),_root.camera.scene.getNextHighestDepth());
            _loc3_._x = game.entities.EntityManager.player.char._x + 100;
            _loc3_._y = game.entities.EntityManager.player.char._y - 40;
            _loc3_.onEnterFrame = function()
            {
               this._x = game.entities.EntityManager.player.char._x + 100;
               this._y = game.entities.EntityManager.player.char._y - 40;
            };
            break;
         case "up":
         default:
            return;
      }
   }
}
