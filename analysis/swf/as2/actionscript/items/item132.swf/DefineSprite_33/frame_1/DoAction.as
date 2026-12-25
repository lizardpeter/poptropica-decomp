stop();
i = 1;
while(i <= 6)
{
   eventName = "cf_gotPiece" + i;
   if(!_root.camera.scene.char.avatar.checkEvent(eventName))
   {
      incomplete = true;
      paper["p" + i]._visible = false;
   }
   i++;
}
if(incomplete)
{
   paper.p1._x -= 20;
   paper.p1._y -= 20;
   paper.m1._x -= 20;
   paper.m1._y -= 20;
   paper.p2._x += 20;
   paper.p2._y -= 10;
   paper.m2._x += 20;
   paper.m2._y -= 10;
   paper.p3._x -= 10;
   paper.p3._y -= 5;
   paper.m3._x -= 10;
   paper.m3._y -= 5;
   paper.p4._x += 10;
   paper.p4._y += 5;
   paper.m4._x += 10;
   paper.m4._y += 5;
   paper.p5._x -= 20;
   paper.p5._y += 25;
   paper.m5._x -= 20;
   paper.m5._y += 25;
   paper.p6._x += 30;
   paper.p6._y += 20;
   paper.m6._x += 30;
   paper.m6._y += 20;
}
interactive = true;
