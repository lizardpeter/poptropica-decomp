class polis.Player extends polis.Competitor
{
   var char;
   var clearRanks;
   var scores;
   var tempScore;
   var tribe;
   var x0;
   var y0;
   function Player(char_mc, myTribe)
   {
      super();
      this.char = char_mc;
      this.x0 = this.char._x;
      this.y0 = this.char._y;
      this.tribe = myTribe;
   }
   function encode()
   {
      return {scores:this.scores};
   }
   function decode(dataObj)
   {
      this.scores = dataObj.scores;
   }
   function doReset()
   {
   }
   function setScore(matchType, s)
   {
      this.scores[matchType] = this.tempScore = s;
   }
   function getScore(matchType)
   {
      if(matchType == null)
      {
         return this.tempScore;
      }
      return this.scores[matchType];
   }
   function clearScores()
   {
      var _loc3_ = polis.Matches.NUM_TYPES;
      this.scores = new Array(_loc3_);
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.scores[_loc2_] = 0;
         _loc2_ = _loc2_ + 1;
      }
      this.clearRanks();
   }
   function isNpc()
   {
      return false;
   }
}
