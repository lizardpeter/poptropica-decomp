scene._alpha = 0;
t = 0;
by = scene.warship._y;
scene.warship.setMask(scene.shipMask);
onEnterFrame = function()
{
   if(scene._alpha < 100)
   {
      scene._alpha += 1;
   }
   scene.warship._x -= 1;
   t -= 0.1;
   scene.warship._y = by + 2 * Math.sin(t);
   scene.warship._rotation = 2 * Math.cos(t);
   if(scene.warship._x < -200)
   {
      delete onEnterFrame;
      _root.char.loadScene("TradeMain2", 3650, 912);
   }
};
