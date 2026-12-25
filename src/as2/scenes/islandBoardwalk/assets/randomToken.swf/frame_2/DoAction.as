function findGround()
{
   while(!grounded)
   {
      _y += 10;
      if(_y > scene.baseGround)
      {
         _y = scene.baseGround;
         grounded = true;
         return;
      }
      for(var _loc1_ in scene)
      {
         platform = scene[_loc1_];
         if(platform.id == "hit" && platform.funcName == "platformHit")
         {
            if(hit.hitTest(platform))
            {
               grounded = true;
               if(_x > platform._x + platform._width / 2)
               {
                  _x > platform._x + platform._width / 2;
               }
               else if(_x < platform._x - platform._width / 2)
               {
                  _x = platform._x - platform._width / 2;
               }
               _y = platform._y + (_x - platform._x) * Math.tan(platform._rotation * 3.141592653589793 / 180);
            }
         }
      }
   }
}
scene = _root.camera.scene;
grounded = false;
t = 0;
findGround();
onEnterFrame = function()
{
   t += 0.2;
   shine._rotation += 10;
   shine._alpha = 100 * Math.sin(t) - 50;
   if(hit.hitTest(scene.char.hit))
   {
      delete onEnterFrame;
      _visible = false;
      scene.sharedContent.addToken();
   }
};
