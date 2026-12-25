package engine.components
{
   import ash.core.Component;
   
   public class SpatialWrap extends Component
   {
      
      public var wrapX:Number = 0;
      
      public var wrapY:Number = 0;
      
      public var x:Number = 0;
      
      public var y:Number = 0;
      
      public function SpatialWrap(param1:int = 0, param2:int = 0)
      {
         super();
         this.wrapX = param1;
         this.wrapY = param2;
         this.x = 0;
         this.y = 0;
      }
   }
}

