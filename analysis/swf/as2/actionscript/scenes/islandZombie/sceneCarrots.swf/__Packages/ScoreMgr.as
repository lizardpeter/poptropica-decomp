class ScoreMgr
{
   var dest;
   var pixScore;
   var score;
   var scoreClip;
   function ScoreMgr(src, pixSize)
   {
      this.scoreClip = src;
      this.scoreClip.swapDepths(src._parent.getNextHighestDepth());
      this.dest = src._parent.createEmptyMovieClip("pixScore",src._parent.getNextHighestDepth());
      this.score = 0;
      this.scoreClip.fldScore.text = "Score: " + this.score;
      this.pixScore = new PixClip(src,this.dest,pixSize,src._width,src._height,true);
   }
   function update(s)
   {
      this.score += s;
      this.scoreClip.fldScore.text = "Score: " + this.score;
      this.pixScore.update();
   }
   function getScore()
   {
      return this.score;
   }
   function updatePos()
   {
      this.dest._x = this.scoreClip._x;
      this.dest._y = this.scoreClip._y;
   }
}
