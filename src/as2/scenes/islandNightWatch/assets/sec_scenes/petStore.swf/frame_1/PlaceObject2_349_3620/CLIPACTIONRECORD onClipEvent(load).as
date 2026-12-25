function reset()
{
   f = 0;
   iFreq = random(120) + 1;
   this.onEnterFrame = cycle;
}
function cycle()
{
   f++;
   if(f == iFreq)
   {
      _loc2_ = random(2);
      if(_loc2_ == 0)
      {
         gotoAndPlay("squak");
      }
      else
      {
         gotoAndPlay("Shuffleidle");
      }
      delete this.onEnterFrame;
   }
}
function click()
{
   delete this.onEnterFrame;
   gotoAndPlay("Flapwingswhenclicked");
}
var iFreq;
var f;
reset();
