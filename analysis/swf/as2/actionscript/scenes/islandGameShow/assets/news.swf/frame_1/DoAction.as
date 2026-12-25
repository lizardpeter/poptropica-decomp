stop();
onEnterFrame = function()
{
   if(_root.sceneIsVisible)
   {
      delete onEnterFrame;
      nextFrame();
   }
};
