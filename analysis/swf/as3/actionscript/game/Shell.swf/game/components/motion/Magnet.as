package game.components.motion
{
   import ash.core.Component;
   
   public class Magnet extends Component
   {
      
      public static var NORTH:uint = 0;
      
      public static var SOUTH:uint = 1;
      
      public var active:Boolean = true;
      
      public var force:Number;
      
      public var polarity:uint;
      
      public var field:Number;
      
      public function Magnet(param1:Number, param2:Number, param3:uint = 0)
      {
         super();
         this.force = param1;
         this.polarity = param3;
         this.field = param2;
      }
   }
}

