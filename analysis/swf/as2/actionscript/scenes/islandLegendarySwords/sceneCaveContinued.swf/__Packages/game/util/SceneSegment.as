class game.util.SceneSegment
{
   static var segments = [];
   static var currentSeg = 0;
   function SceneSegment()
   {
   }
   static function AddSegment($bounds, $npcs)
   {
      var _loc1_ = {};
      _loc1_.cameraSeg = $bounds;
      _loc1_.npcs = $npcs;
      segments.push(_loc1_);
   }
   static function ActivateSegment($index)
   {
      currentSeg = $index;
      _root.camera.scene.leftLimit = segments[$index].cameraSeg.left;
      _root.camera.scene.rightLimit = segments[$index].cameraSeg.right;
      _root.camera.scene.upLimit = segments[$index].cameraSeg.up;
      _root.camera.scene.downLimit = segments[$index].cameraSeg.down;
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
      game.entities.EntityManager.InitEntities(segments[$index].npcs);
      game.entities.EntityManager.ActivateGroup(segments[$index].npcs);
   }
}
