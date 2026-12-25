package game.scenes.hub.tutorial
{
   import ash.core.Component;
   
   public class Fish extends Component
   {
      
      public var periodIncrement:Number;
      
      public var periodOffset:Number;
      
      public var direction:Number;
      
      public var period:Number = 0;
      
      public function Fish(periodIncrement:Number, periodOffset:Number, direction:Number)
      {
         super();
         this.periodIncrement = periodIncrement;
         this.periodOffset = periodOffset;
         this.direction = direction;
      }
   }
}

