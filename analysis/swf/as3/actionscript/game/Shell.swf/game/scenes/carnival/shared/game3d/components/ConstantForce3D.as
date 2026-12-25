package game.scenes.carnival.shared.game3d.components
{
   import ash.core.Component;
   
   public class ConstantForce3D extends Component
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public function ConstantForce3D(fx:Number = 0, fy:Number = 0, fz:Number = 0)
      {
         super();
         this.x = fx;
         this.y = fy;
         this.z = fz;
      }
   }
}

