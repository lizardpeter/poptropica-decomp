function FireJet() /*: 10 */
{
   this.onEnterFrame = function() /*: 10 */
   {
      function Destroy(puffT)
      {
         puffT.removeMovieClip();
      }
      var _loc3_ = Math.round(random(4) + 1);
      var _loc2_ = undefined;
      switch(_loc3_)
      {
         case 1:
            _loc2_ = this.attachMovie("Puff1", String("puff" + puffNum), this.getNextHighestDepth());
            break;
         case 2:
            _loc2_ = this.attachMovie("Puff2", String("puff" + puffNum), this.getNextHighestDepth());
            break;
         case 3:
            _loc2_ = this.attachMovie("Puff3", String("puff" + puffNum), this.getNextHighestDepth());
            break;
         case 4:
            _loc2_ = this.attachMovie("Puff4", String("puff" + puffNum), this.getNextHighestDepth());
            break;
      }
      puffNum++;
      _loc2_._rotation = random(360);
      _loc2_._xscale = 10;
      _loc2_._yscale = 10;
      com.greensock.TweenLite.to(_loc2_, 0.7, {_y: 100, _alpha: 0, _xscale: 100, _yscale: 100, onComplete: Destroy, onCompleteParams: [_loc2_]});
   };
}
function StopJet()
{
   delete this.onEnterFrame;
}
var puffNum = 0;
