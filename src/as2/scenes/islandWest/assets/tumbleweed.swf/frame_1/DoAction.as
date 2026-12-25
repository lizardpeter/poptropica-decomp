function init()
{
   shape.gotoAndStop(Math.round(Math.random()) + 1);
   _xscale = _yscale = Math.random() * 50 + 50;
   _x = -_root.camera._x - 50;
   if(scene.char.currentHit._rotation == 0 && scene.char.currentHit._x - scene.char.currentHit._width / 2 < -_root.camera._x)
   {
      _y = ground = scene.char._y;
   }
   else if(scene.char._y == scene.baseGround)
   {
      _y = ground = scene.baseGround;
   }
   else
   {
      _y = ground = scene.baseGround + 1000;
   }
   shape._rotation = Math.random() * 360;
   t = 0;
   vx = Math.random() * 6 + 6;
   onEnterFrame = moveTumbleweed;
   _visible = true;
}
function moveTumbleweed()
{
   _x += vx;
   t += 0.08;
   _y = ground - Math.abs(2 * vx * Math.sin(t));
   shape._rotation += vx;
   if(_x > -_root.camera._x + 690)
   {
      _visible = false;
      onEnterFrame = function()
      {
         if(Math.random() * 30 * 12 < 1)
         {
            init();
         }
      };
   }
}
scene = _parent._parent;
init();
