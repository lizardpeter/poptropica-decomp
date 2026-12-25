package game.scenes.carnival.shared.ferrisWheel.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class FerrisSwing extends Component
   {
      
      public var radius:Number;
      
      public var axisAngle:Number;
      
      public var centerOfMass:Point;
      
      public var restoreSpring:Number = 0.1;
      
      public function FerrisSwing(centerPt:Point = null)
      {
         super();
         if(centerPt != null)
         {
            this.centerOfMass = centerPt;
         }
      }
   }
}

