package game.scenes.poptropolis.shared.data
{
   import game.data.profile.TribeData;
   
   public class PoptropolisPlayer extends Competitor
   {
      
      public function PoptropolisPlayer(myTribe:TribeData)
      {
         super();
         super.tribe = myTribe;
      }
      
      public function setMatchScore(matchType:int, s:Number) : void
      {
         this.tempScore = s;
      }
      
      public function getMatchScore(matchType:int = -1) : int
      {
         return super.tempScore;
      }
      
      override public function isNpc() : Boolean
      {
         return false;
      }
   }
}

