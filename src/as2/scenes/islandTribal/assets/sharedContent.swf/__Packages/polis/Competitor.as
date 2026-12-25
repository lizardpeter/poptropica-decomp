class polis.Competitor
{
   function Competitor()
   {
   }
   function getTribe()
   {
      return this.tribe;
   }
   function setTribe(t)
   {
      this.tribe = t;
   }
   function getScore()
   {
      return this.tempScore;
   }
   function isNpc()
   {
      return true;
   }
   function setRanks(arr)
   {
      if(arr == null)
      {
         this.clearRanks();
         return;
      }
      for(var _loc2_ = arr.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(arr[_loc2_] == null)
         {
            arr[_loc2_] = -1;
         }
      }
      this.ranks = arr;
   }
   function getRanks()
   {
      return this.ranks;
   }
   function clearRanks()
   {
      var _loc3_ = polis.Matches.NUM_TYPES;
      this.ranks = new Array(_loc3_);
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.ranks[_loc2_] = -1;
      }
   }
   function setRank(matchType, rank) /*: 4 3 2 */
   {
      this.ranks[matchType] = rank;
   }
   function getRank(matchType)
   {
      return this.ranks[matchType];
   }
   function getTotalRank()
   {
      if(this.totalRank != null)
      {
         return this.totalRank;
      }
      var _loc3_ = 0;
      for(var _loc2_ = this.ranks.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.ranks[_loc2_] != -1)
         {
            _loc3_ += this.ranks[_loc2_];
         }
      }
      this.totalRank = _loc3_;
      return this.totalRank;
   }
}
