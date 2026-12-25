package game.components.motion
{
   import ash.core.Component;
   
   public class IKControl extends Component
   {
      
      public var head:IKSegment;
      
      public var tail:IKSegment;
      
      public var length:Number;
      
      public var maxBend:Number;
      
      public function IKControl()
      {
         super();
      }
   }
}

