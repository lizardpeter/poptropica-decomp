package game.scenes.poptropolis.shared.data
{
   import game.data.profile.TribeData;
   
   public class Competitor
   {
      
      public var tribe:TribeData;
      
      private var _ranks:Vector.<int>;
      
      public var totalRank:int;
      
      public var tempScore:Number;
      
      public function Competitor()
      {
         super();
         this.totalRank = -1;
      }
      
      public function setScore(n:Number) : void
      {
         this.tempScore = n;
      }
      
      public function getScore() : Number
      {
         return this.tempScore;
      }
      
      public function setTribe(tribeData:TribeData) : void
      {
         this.tribe = tribeData;
      }
      
      public function isNpc() : Boolean
      {
         return true;
      }
      
      public function setRanks(arr:Vector.<int>) : void
      {
         var i:int = 0;
         if(arr == null)
         {
            this.clearRanks();
            return;
         }
         for(i = arr.length - 1; i >= 0; )
         {
            if(isNaN(arr[i]))
            {
               arr[i] = -1;
            }
            i--;
         }
         this._ranks = arr;
      }
      
      public function getRanks() : Vector.<int>
      {
         return this._ranks;
      }
      
      public function clearRanks() : void
      {
         var i:int = 0;
         var len:int = 11;
         this._ranks = new Vector.<int>(len);
         for(i = 0; i < len; )
         {
            this._ranks[i] = -1;
            i++;
         }
      }
      
      public function setRank(matchType:int, rank:int) : void
      {
         if(this._ranks != null)
         {
            this._ranks[matchType] = rank;
         }
         else
         {
            trace(this," :: Error :: setRank : cannot set rank because ranks has yet to be defined.");
         }
      }
      
      public function getRank(matchType:int) : int
      {
         return this._ranks[matchType];
      }
      
      public function getTotalRank() : int
      {
         var i:int = 0;
         if(this.totalRank != -1)
         {
            return this.totalRank;
         }
         var cnt:int = 0;
         for(i = this._ranks.length - 1; i >= 0; )
         {
            if(_ranks[i] != -1)
            {
               cnt += this._ranks[i];
            }
            i--;
         }
         this.totalRank = cnt;
         return this.totalRank;
      }
   }
}

