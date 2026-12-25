function FireJet() /*: 9 */
{
   _root.trc("firing jet!");
   this.onEnterFrame = function() /*: 8 */
   {
      function Destroy()
      {
         this.removeMovieClip(puff);
      }
      var _loc2_ = Math.round(random(4) + 1);
      var puff;
      switch(_loc2_)
      {
         case 1:
            puff = this.attachMovie("Puff1", String("puff" + puffNum), this.getNextHighestDepth());
            break;
         case 2:
            puff = this.attachMovie("Puff2", String("puff" + puffNum), this.getNextHighestDepth());
            break;
         case 3:
            puff = this.attachMovie("Puff3", String("puff" + puffNum), this.getNextHighestDepth());
            break;
         case 4:
            puff = this.attachMovie("Puff4", String("puff" + puffNum), this.getNextHighestDepth());
            break;
      }
      puffNum++;
      puff._rotation = random(360);
      puff._xscale = 10;
      puff._yscale = 10;
      com.greensock.TweenLite.to(puff, 0.7, {_y: 100, _alpha: 0, _xscale: 100, _yscale: 100, onComplete: Destroy});
   };
}
function StopJet()
{
   _root.trc("stopping jet!");
   delete this.onEnterFrame;
}
var puffNum = 0;
