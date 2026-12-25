package game.scenes.poptropolis.shared.data
{
   public class MatchType
   {
      
      public var id:int;
      
      public var displayName:String;
      
      public var eventName:String;
      
      public var minScore:int;
      
      public var maxScore:int;
      
      public var rounding:Number;
      
      public var unitType:String;
      
      public var invertScore:Boolean;
      
      public var precision:int;
      
      public function MatchType(n:int, nameStr:String, eventStr:String, max:int, min:int, unit:String = "m", round:Number = NaN)
      {
         super();
         this.maxScore = max;
         this.minScore = min;
         this.id = n;
         this.displayName = nameStr;
         if(unit == "")
         {
            this.unitType = "m";
         }
         else
         {
            this.unitType = unit;
         }
         if(isNaN(round))
         {
            this.rounding = 1;
            this.precision = 0;
         }
         else
         {
            this.rounding = round;
            if(round < 0.1)
            {
               this.precision = 2;
            }
            else if(round < 1)
            {
               this.precision = 1;
            }
            else
            {
               this.precision = 0;
            }
         }
         this.eventName = eventStr;
      }
      
      public function isBetter(s1:Number, s2:Number) : Boolean
      {
         if(this.invertScore == true)
         {
            return s2 > s1;
         }
         return s1 > s2;
      }
      
      public function scoreDown(s:Number) : Number
      {
         if(this.invertScore == true)
         {
            if(s + this.rounding > this.maxScore)
            {
               return this.maxScore;
            }
            return s + this.rounding;
         }
         if(s - this.rounding < this.minScore)
         {
            return this.minScore;
         }
         return s - this.rounding;
      }
      
      public function roundScore(s:Number) : Number
      {
         return Math.round(s / this.rounding) * this.rounding;
      }
      
      public function getRandScore(skill:int) : Number
      {
         var score:Number = this.maxScore - (this.maxScore - this.minScore) * Math.random() * (1 - skill / 100);
         return Math.round(score / this.rounding) * this.rounding;
      }
   }
}

