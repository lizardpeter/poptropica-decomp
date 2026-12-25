function chooseTarget()
{
   tr = Math.random() * 60 - 40;
}
chooseTarget();
onEnterFrame = function()
{
   _rotation = _rotation + (tr - _rotation) / 4;
   if(Math.random() * 30 < 1)
   {
      chooseTarget();
   }
};
