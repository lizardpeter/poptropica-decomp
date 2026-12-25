onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
_Y = -600;
vy = 5;
onEnterFrame = function()
{
   _Y = _Y + vy;
   if(_Y >= 100)
   {
      vy -= 0.1;
      if(vy <= 0)
      {
         delete onEnterFrame;
         _root.camera.scene.endExplosionCutScene();
      }
   }
};
