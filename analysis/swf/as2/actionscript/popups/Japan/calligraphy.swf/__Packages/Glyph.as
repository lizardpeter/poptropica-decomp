class Glyph extends MovieClip
{
   var strokes;
   function Glyph()
   {
      super();
      this.strokes = [];
   }
   function initStrokes()
   {
      this.strokes.length = 0;
      var _loc3_ = 0;
      var _loc2_ = this["stroke" + _loc3_];
      while(_loc2_ != null)
      {
         _loc2_._visible = false;
         this.strokes[_loc3_] = _loc2_;
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["stroke" + _loc3_];
      }
   }
   function doClear()
   {
      var _loc2_ = this.strokes.length - 1;
      while(_loc2_ >= 0)
      {
         this.strokes[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ - 1;
      }
      this.strokes.length = 0;
   }
   function getNumStrokes()
   {
      return this.strokes.length;
   }
   function getStroke(i)
   {
      return this.strokes[i];
   }
   function newStroke()
   {
      var _loc2_ = this.getNextHighestDepth();
      var _loc3_ = this.attachMovie("UserStroke","s" + _loc2_,_loc2_);
      this.strokes.push(_loc3_);
      return _loc3_;
   }
   function pushStroke(s)
   {
      this.strokes.push(s);
   }
   function popStroke()
   {
      var _loc2_ = MovieClip(this.strokes.pop());
      _loc2_.fadeOut();
   }
}
