package game.scenes.hub.race
{
   public class RaceRewardsData
   {
      
      public var rewards:Vector.<Reward>;
      
      public function RaceRewardsData(xml:XML = null)
      {
         super();
         parse(xml);
      }
      
      private function parse(xml:XML = null) : void
      {
         var i:int = 0;
         if(xml == null)
         {
            return;
         }
         rewards = new Vector.<Reward>();
         for(i = 0; i < xml.children().length(); )
         {
            rewards.push(new Reward(xml.children()[i]));
            i++;
         }
      }
      
      public function getRewardById(id:String) : Reward
      {
         for each(var reward:Reward in rewards)
         {
            if(reward.id == id)
            {
               return reward;
            }
         }
         return null;
      }
   }
}

