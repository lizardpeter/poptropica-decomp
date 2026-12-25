class polis.Competitor
{
   var ranks;
   var tempScore;
   var totalRank;
   var tribe;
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
         return undefined;
      }
      var _loc2_ = arr.length - 1;
      while(_loc2_ >= 0)
      {
         if(arr[_loc2_] == null)
         {
            arr[_loc2_] = -1;
         }
         _loc2_ = _loc2_ - 1;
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
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.ranks[_loc2_] = -1;
         _loc2_ = _loc2_ + 1;
      }
   }
   function setRank(matchType, rank)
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
      var _loc2_ = this.ranks.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.ranks[_loc2_] != -1)
         {
            _loc3_ += this.ranks[_loc2_];
         }
         _loc2_ = _loc2_ - 1;
      }
      this.totalRank = _loc3_;
      return this.totalRank;
   }
}
