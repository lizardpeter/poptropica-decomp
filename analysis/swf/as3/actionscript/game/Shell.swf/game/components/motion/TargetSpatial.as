package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   
   public class TargetSpatial extends Component
   {
      
      public var target:Spatial;
      
      public var addition:SpatialAddition;
      
      public function TargetSpatial(param1:Spatial = null)
      {
         super();
         this.target = param1;
      }
      
      override public function destroy() : void
      {
         this.target = null;
         this.addition = null;
         super.destroy();
      }
   }
}

