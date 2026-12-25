class game.util.SceneSegment
{
   static var segments = [];
   static var currentSeg = 0;
   function SceneSegment()
   {
   }
   static function AddSegment($bounds, $npcs) /*: 4 3 2 */
   {
      var _loc1_ = {};
      _loc1_.cameraSeg = $bounds;
      _loc1_.npcs = $npcs;
      game.util.SceneSegment.segments.push(_loc1_);
   }
   static function ActivateSegment($index)
   {
      game.util.SceneSegment.currentSeg = $index;
      _root.camera.scene.leftLimit = game.util.SceneSegment.segments[$index].cameraSeg.left;
      _root.camera.scene.rightLimit = game.util.SceneSegment.segments[$index].cameraSeg.right;
      _root.camera.scene.upLimit = game.util.SceneSegment.segments[$index].cameraSeg.up;
      _root.camera.scene.downLimit = game.util.SceneSegment.segments[$index].cameraSeg.down;
      if(_root.camera.scene["segWall" + $index])
      {
         _root.camera.scene["segWall" + $index].id = null;
         _root.camera.scene["segWall" + $index].funcName = null;
         _root.camera.scene["segWall" + $index]._visible = false;
      }
      if(_root.camera.scene["rBarrier" + $index])
      {
         _root.camera.scene["rBarrier" + $index]._visible = false;
      }
      game.entities.EntityManager.InitEntities(game.util.SceneSegment.segments[$index].npcs);
      game.entities.EntityManager.ActivateGroup(game.util.SceneSegment.segments[$index].npcs);
   }
}
