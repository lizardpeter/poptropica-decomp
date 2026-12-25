_alpha = 260;
onEnterFrame = function()
{
   if(_root.sceneIsVisible)
   {
      _alpha = _alpha - 2;
   }
   if(_alpha <= 0)
   {
      delete onEnterFrame;
      _visible = false;
      _root.camera.scene.endLaterThatDay();
   }
};
