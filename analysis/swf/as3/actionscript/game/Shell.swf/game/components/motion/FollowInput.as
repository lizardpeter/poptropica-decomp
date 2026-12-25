package game.components.motion
{
   import ash.core.Component;
   
   public class FollowInput extends Component
   {
      
      public var rate:Number;
      
      public function FollowInput(param1:Number = 1)
      {
         super();
         this.rate = param1;
      }
   }
}

