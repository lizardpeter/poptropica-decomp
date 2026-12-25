package game.components.motion
{
   import ash.core.Component;
   
   public class MotionControl extends Component
   {
      
      public var lockInput:Boolean = false;
      
      public var inputActive:Boolean = false;
      
      public var inputStateChange:Boolean = false;
      
      public var inputStateDown:Boolean = false;
      
      public var forceTarget:Boolean;
      
      public var moveToTarget:Boolean;
      
      public function MotionControl()
      {
         super();
      }
   }
}

