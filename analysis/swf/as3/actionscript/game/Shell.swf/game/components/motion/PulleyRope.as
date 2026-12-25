package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   
   public class PulleyRope extends Component
   {
      
      public var startSpatial:Spatial;
      
      public var endSpatial:Spatial;
      
      public var originalHeight:Number;
      
      public var lastEndY:Number = -100000;
      
      public function PulleyRope(param1:Spatial, param2:Spatial)
      {
         super();
         startSpatial = param1;
         endSpatial = param2;
      }
   }
}

