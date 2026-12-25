package game.scenes.con3.shared.rayReflect
{
   import ash.core.Component;
   import flash.display.Shape;
   
   public class ReflectToRayCollision extends Component
   {
      
      internal var _shape:Shape = new Shape();
      
      public function ReflectToRayCollision()
      {
         super();
      }
      
      public function get shape() : Shape
      {
         return this._shape;
      }
   }
}

