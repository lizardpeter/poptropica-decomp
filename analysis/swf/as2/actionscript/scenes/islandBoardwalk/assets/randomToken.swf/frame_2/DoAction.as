function findGround()
{
   while(!grounded)
   {
      _Y = _Y + 10;
      if(_Y > scene.baseGround)
      {
         _Y = scene.baseGround;
         grounded = true;
         return undefined;
      }
      for(var _loc1_ in scene)
      {
         platform = scene[_loc1_];
         if(platform.id == "hit" && platform.funcName == "platformHit")
         {
            if(hit.hitTest(platform))
            {
               grounded = true;
               if(_X > platform._x + platform._width / 2)
               {
                  _X > platform._x + platform._width / 2;
               }
               else if(_X < platform._x - platform._width / 2)
               {
                  _X = platform._x - platform._width / 2;
               }
               _Y = platform._y + (_X - platform._x) * Math.tan(platform._rotation * 3.141592653589793 / 180);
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
