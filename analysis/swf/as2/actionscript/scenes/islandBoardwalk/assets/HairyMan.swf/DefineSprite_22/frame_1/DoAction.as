stop();
onEnterFrame = function()
{
   isLeft = _root.camera.scene.char._x < _root.camera.scene.HairyMan._x;
   if(_root.camera.scene.HairyMan._xscale < 0)
   {
      isLeft = !isLeft;
   }
   curFrame = isLeft + 2;
   gotoAndStop(curFrame);
};
