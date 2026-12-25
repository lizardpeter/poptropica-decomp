class polis.Player extends polis.Competitor
{
   function Player(char_mc, myTribe) /*: 5 4 3 */
   {
      super();
      this.char = char_mc;
      this.x0 = this.char._x;
      this.y0 = this.char._y;
      this.tribe = myTribe;
   }
   function encode() /*: 3 */
   {
      return {scores: this.scores};
   }
   function decode(dataObj)
   {
      this.scores = dataObj.scores;
   }
   function doReset()
   {
   }
   function setScore(matchType, s) /*: 4 3 2 */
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
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.scores[_loc2_] = 0;
      }
      this.clearRanks();
   }
   function isNpc()
   {
      return false;
   }
}
