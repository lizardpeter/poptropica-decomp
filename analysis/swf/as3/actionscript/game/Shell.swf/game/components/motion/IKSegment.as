package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   
   public class IKSegment extends Component
   {
      
      public var previous:IKSegment;
      
      public var next:IKSegment;
      
      public var spatial:Spatial;
      
      public var size:Number;
      
      public function IKSegment(param1:Number = 20)
      {
         super();
         this.size = param1;
      }
   }
}

