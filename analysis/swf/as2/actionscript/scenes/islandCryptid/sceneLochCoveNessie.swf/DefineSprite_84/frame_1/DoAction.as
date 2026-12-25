tr = 0;
onEnterFrame = function()
{
   if(Math.random() * 30 < 1)
   {
      tr = Math.random() * 20;
   }
   _rotation = _rotation + (tr - _rotation) / 2;
};
