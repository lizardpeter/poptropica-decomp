package game.scenes.virusHunter.shipDemo.components
{
   import ash.core.Component;
   
   public class PointValue extends Component
   {
      
      public var value:Number;
      
      public var _redeem:Boolean = false;
      
      public function PointValue(value:Number)
      {
         super();
         this.value = value;
      }
   }
}

