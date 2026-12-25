package game.scenes.poptropolis.shared
{
   import game.scenes.poptropolis.shared.data.Competitor;
   import game.scenes.poptropolis.shared.data.MatchType;
   import game.scenes.poptropolis.shared.data.Opponent;
   import game.scenes.poptropolis.shared.data.PoptropolisPlayer;
   
   public class Rankings
   {
      
      public static const NO_RANK:int = -1;
      
      public function Rankings()
      {
         super();
      }
      
      public function assignScores(match:MatchType, opponents:Vector.<Opponent>) : void
      {
         var npc:Opponent = null;
         var i:int = 0;
         for(i = opponents.length - 1; i >= 0; )
         {
            npc = opponents[i];
            if(!isNaN(npc.tempScore))
            {
               npc.tempScore = match.roundScore(npc.tempScore);
            }
            else
            {
               npc.tempScore = match.getRandScore(npc.skill);
            }
            i--;
         }
      }
      
      public function assignRanks(match:MatchType, player:PoptropolisPlayer, opponents:Vector.<Opponent>) : void
      {
         var nxt:Competitor = null;
         var cur:Competitor = null;
         var j:int = 0;
         var i:int = 0;
         var ranks:Vector.<Competitor> = this.makeCompetitorVector(opponents,player);
         var m_id:int = match.id;
         if(match.invertScore != true)
         {
            ranks.sort(this.compareDescending);
         }
         else
         {
            ranks.sort(this.compareAscending);
         }
         var prev:Competitor = ranks[0];
         prev.setRank(m_id,0);
         var len:int = int(ranks.length);
         for(i = 1; i < len; )
         {
            cur = ranks[i];
            if(match.isBetter(prev.tempScore,cur.tempScore))
            {
               cur.setRank(m_id,i);
               prev = cur;
            }
            else
            {
               if(cur == player)
               {
                  prev.tempScore = match.scoreDown(cur.tempScore);
                  ranks[i - 1] = cur;
                  ranks[i] = prev;
                  cur.setRank(m_id,i - 1);
                  prev = cur;
                  cur = ranks[i];
               }
               else
               {
                  cur.tempScore = match.scoreDown(prev.tempScore);
                  cur.setRank(m_id,i);
               }
               if(cur.tempScore == prev.tempScore)
               {
                  prev = cur;
               }
               else
               {
                  for(j = i + 1; j < len; )
                  {
                     nxt = ranks[j];
                     if(!match.isBetter(nxt.tempScore,cur.tempScore))
                     {
                        break;
                     }
                     ranks[j - 1] = nxt;
                     j++;
                  }
                  ranks[j - 1] = cur;
                  i--;
               }
            }
            i++;
         }
      }
      
      public function compareDescending(comp1:Competitor, comp2:Competitor) : Number
      {
         if(comp1.tempScore > comp2.tempScore)
         {
            return -1;
         }
         if(comp1.tempScore == comp2.tempScore)
         {
            return 0;
         }
         return 1;
      }
      
      public function compareAscending(comp1:Competitor, comp2:Competitor) : Number
      {
         if(comp1.tempScore < comp2.tempScore)
         {
            return -1;
         }
         if(comp1.tempScore == comp2.tempScore)
         {
            return 0;
         }
         return 1;
      }
      
      public function getRankings(match_id:int, player:PoptropolisPlayer, opponents:Vector.<Opponent>) : Vector.<Competitor>
      {
         var cur:Competitor = null;
         var s:int = 0;
         var insert:* = 0;
         var i:int = 0;
         var j:int = 0;
         var ranks:Vector.<Competitor> = this.makeCompetitorVector(opponents,player);
         var len:int = int(ranks.length);
         for(i = 1; i < len; )
         {
            cur = ranks[i];
            s = cur.getRank(match_id);
            insert = i;
            for(j = i - 1; j >= 0; )
            {
               if(ranks[j].getRank(match_id) < s)
               {
                  break;
               }
               ranks[insert] = ranks[j];
               insert = j;
               j--;
            }
            ranks[insert] = cur;
            i++;
         }
         return ranks;
      }
      
      public function getLeaders(player:PoptropolisPlayer, opponents:Vector.<Opponent>) : Vector.<Competitor>
      {
         var cur:Object = null;
         var tot:int = 0;
         var insert:* = 0;
         var i:int = 0;
         var j:int = 0;
         var leaders:Vector.<Competitor> = this.makeCompetitorVector(opponents,player);
         var len:int = int(leaders.length);
         for(i = 1; i < len; )
         {
            cur = leaders[i];
            tot = int(cur.getTotalRank());
            insert = i;
            for(j = i - 1; j >= 0; )
            {
               if(leaders[j].getTotalRank() <= tot)
               {
                  break;
               }
               leaders[insert] = leaders[j];
               insert = j;
               j--;
            }
            leaders[insert] = cur;
            i++;
         }
         return leaders;
      }
      
      public function getNpcLeaders(opponents:Vector.<Opponent>) : Vector.<Opponent>
      {
         var cur:Object = null;
         var tot:int = 0;
         var insert:* = 0;
         var i:int = 0;
         var j:int = 0;
         var leaders:Vector.<Opponent> = opponents.slice();
         var len:int = int(leaders.length);
         for(i = 1; i < len; )
         {
            cur = leaders[i];
            tot = int(cur.getTotalRank());
            insert = i;
            for(j = i - 1; j >= 0; )
            {
               if(leaders[j].getTotalRank() <= tot)
               {
                  break;
               }
               leaders[insert] = leaders[j];
               insert = j;
               j--;
            }
            leaders[insert] = cur;
            i++;
         }
         return leaders;
      }
      
      public function assignSkills(opponents:Vector.<Opponent>) : void
      {
         var ind:int = 0;
         var i:int = 0;
         var len:int = int(opponents.length);
         var increment:Number = 100 / (len + 1);
         var skills:Vector.<int> = new Vector.<int>(len);
         for(i = 0; i < len; )
         {
            skills[i] = (i + 1) * increment;
            i++;
         }
         for(i = 0; i < len; )
         {
            ind = Math.floor(Math.random() * skills.length);
            opponents[i].skill = skills[ind];
            skills[ind] = skills[skills.length - 1];
            skills.length--;
            i++;
         }
      }
      
      private function makeCompetitorArray(opponents:Vector.<Opponent>, player:PoptropolisPlayer = null) : Array
      {
         var i:int = 0;
         var vec:Array = [];
         var len:int = int(opponents.length);
         for(i = 0; i < len; )
         {
            vec.push(opponents[i]);
            i++;
         }
         if(player)
         {
            vec.push(player);
         }
         return vec;
      }
      
      private function makeCompetitorVector(opponents:Vector.<Opponent>, player:PoptropolisPlayer = null) : Vector.<Competitor>
      {
         var i:int = 0;
         var competitors:Vector.<Competitor> = new Vector.<Competitor>();
         var len:int = int(opponents.length);
         for(i = 0; i < len; )
         {
            competitors.push(opponents[i]);
            i++;
         }
         if(player)
         {
            competitors.push(player);
         }
         return competitors;
      }
   }
}

