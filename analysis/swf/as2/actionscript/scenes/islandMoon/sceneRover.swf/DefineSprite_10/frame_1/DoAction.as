function update()
{
   treads._y -= speed;
   if(treads._y <= base)
   {
      treads._y = init;
   }
}
var speed = 3;
var base = -15;
var init = -10;
