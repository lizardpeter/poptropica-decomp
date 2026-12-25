package game.scenes.hub.town.wheelPopup
{
   import ash.core.Component;
   
   public class PrizeWheel extends Component
   {
      
      public var data:PrizeWheelData;
      
      public function PrizeWheel(data:PrizeWheelData = null)
      {
         super();
         this.data = data;
      }
      
      public function get randomPrizeNumber() : int
      {
         var prize:PrizeData = null;
         var i:int = 0;
         var min:Number = 0;
         var accumulatedWeight:Number = 0;
         var val:Number = Math.random() * 100;
         for(i = 0; i < data.prizes.length; )
         {
            prize = data.prizes[i];
            accumulatedWeight += prize.weight;
            if(val <= accumulatedWeight && val > min)
            {
               return i;
            }
            i++;
         }
         return -1;
      }
   }
}

