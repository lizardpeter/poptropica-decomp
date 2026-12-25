onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
_y = -600;
vy = 5;
onEnterFrame = function()
{
   _y += vy;
   if(_y >= 100)
   {
      vy -= 0.1;
      if(vy <= 0)
      {
         delete onEnterFrame;
         _root.camera.scene.endExplosionCutScene();
      }
   }
};
