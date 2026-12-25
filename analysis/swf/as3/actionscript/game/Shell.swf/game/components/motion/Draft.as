package game.components.motion
{
   import ash.core.Component;
   import engine.components.Motion;
   
   public class Draft extends Component
   {
      
      public var motion:Motion;
      
      public var gravityDampening:Number;
      
      public function Draft(param1:Motion, param2:Number = 0)
      {
         super();
         this.motion = param1;
         gravityDampening = param2;
      }
   }
}

