package game.scenes.poptropolis.shared
{
   import game.scenes.poptropolis.shared.data.Competitor;
   import game.scenes.poptropolis.shared.data.Opponent;
   import game.scenes.poptropolis.shared.data.PoptropolisPlayer;
   
   public class RanksEncoder
   {
      
      private const NPC_SEPARATOR:String = "#";
      
      private const ENCODE_RADIX:int = 36;
      
      public function RanksEncoder()
      {
         super();
      }
      
      public function encodeRanks(player:PoptropolisPlayer, opponents:Vector.<Opponent>) : String
      {
         var rank:int = 0;
         var i:int = 0;
         var j:int = 0;
         var ranks:Vector.<int> = player.getRanks();
         var num_matches:int = int(ranks.length);
         var result:String = "";
         for(i = 0; i < num_matches; )
         {
            rank = ranks[i] + 1;
            result += rank.toString(36);
            i++;
         }
         var num_npcs:int = int(opponents.length);
         for(j = 0; j < num_npcs; )
         {
            result += "#";
            ranks = opponents[j].getRanks();
            for(i = 0; i < num_matches; )
            {
               rank = ranks[i] + 1;
               result += rank.toString(36);
               i++;
            }
            j++;
         }
         return result;
      }
      
      public function decodeRanks(player:PoptropolisPlayer, opponents:Vector.<Opponent>, dataStr:String) : void
      {
         var curChar:String = null;
         var competitor:Competitor = player;
         var ranks:Vector.<int> = new Vector.<int>();
         var charIndex:int = 0;
         var strLen:int = dataStr.length;
         var competitorIndex:int = -1;
         var numOpps:int = int(opponents.length);
         while(charIndex < strLen)
         {
            curChar = dataStr.charAt(charIndex++);
            if(curChar == "#")
            {
               competitor.setRanks(ranks);
               if(++competitorIndex >= numOpps)
               {
                  trace("unexpected poptropolis npc ranks found.");
                  return;
               }
               competitor = opponents[competitorIndex] as Competitor;
               ranks = new Vector.<int>();
            }
            else if(curChar != "\"")
            {
               ranks.push(parseInt(curChar,36) - 1);
            }
         }
         competitor.setRanks(ranks);
      }
   }
}

