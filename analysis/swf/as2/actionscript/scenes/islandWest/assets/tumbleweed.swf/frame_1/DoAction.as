function init()
{
   shape.gotoAndStop(Math.round(Math.random()) + 1);
   _xscale = _yscale = Math.random() * 50 + 50;
   _X = - _root.camera._x - 50;
   if(scene.char.currentHit._rotation == 0 && scene.char.currentHit._x - scene.char.currentHit._width / 2 < - _root.camera._x)
   {
      _Y = ground = scene.char._y;
   }
   else if(scene.char._y == scene.baseGround)
   {
      _Y = ground = scene.baseGround;
   }
   else
   {
      _Y = ground = scene.baseGround + 1000;
   }
   shape._rotation = Math.random() * 360;
   t = 0;
   vx = Math.random() * 6 + 6;
   onEnterFrame = moveTumbleweed;
   _visible = true;
}
function moveTumbleweed()
{
   _X = _X + vx;
   t += 0.08;
   _Y = ground - Math.abs(2 * vx * Math.sin(t));
   shape._rotation += vx;
   if(_X > - _root.camera._x + 690)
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
