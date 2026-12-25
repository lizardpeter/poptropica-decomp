package game.scenes.con2.shared.cardGame
{
   public class CCGScore
   {
      
      public const WINNING_SCORE:uint = 13;
      
      public var score:int;
      
      public function CCGScore()
      {
         super();
         score = 0;
      }
      
      public function hasWinningScore() : Boolean
      {
         return score == 13;
      }
      
      public function winningPoints(points:Number) : Boolean
      {
         return score + points == 13;
      }
      
      public function validPoints(points:Number) : Boolean
      {
         return score + points <= 13 && score + points >= 0;
      }
      
      public function addPoints(points:int) : void
      {
         score += points;
      }
      
      public function removePoints(points:int) : void
      {
         score -= points;
      }
   }
}

