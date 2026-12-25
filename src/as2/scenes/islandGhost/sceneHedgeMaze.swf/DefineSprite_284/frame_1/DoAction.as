function waitState()
{
   if(++timer > 34 && Math.random() < 0.01)
   {
      timer = 0;
      delete this.onEnterFrame;
      this.gotoAndStop(3 + Math.floor(3 * Math.random()));
   }
}
var timer = 0;
gotoAndStop(2);
