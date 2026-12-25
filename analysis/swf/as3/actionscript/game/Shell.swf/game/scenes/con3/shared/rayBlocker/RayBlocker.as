package game.scenes.con3.shared.rayBlocker
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.Shape;
   
   public class RayBlocker extends Component
   {
      
      internal var _shape:Shape = new Shape();
      
      public var particles:Entity;
      
      public function RayBlocker()
      {
         super();
      }
      
      public function get shape() : Shape
      {
         return this._shape;
      }
   }
}

