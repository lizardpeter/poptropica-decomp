function update()
{
   for(var _loc2_ in _root.camera.scene)
   {
      if(_root.camera.scene[_loc2_].isPlayer)
      {
         if(_root.camera.scene[_loc2_] == _root.camera.scene.char)
         {
            if(_root.camera.scene[_loc2_]._xscale > 0)
            {
               flipper.gotoAndStop(1);
            }
            else
            {
               flipper.gotoAndStop(2);
            }
         }
      }
   }
}
stop();
onEnterFrame = update;
