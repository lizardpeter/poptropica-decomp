package game.components.motion
{
   import ash.core.Component;
   
   public class DirectionalMover extends Component
   {
      
      public var veloctiy:Number;
      
      public var acceleration:Number;
      
      public function DirectionalMover(param1:Number = 0, param2:Number = 0)
      {
         super();
         this.veloctiy = param1;
         this.acceleration = param2;
      }
   }
}

