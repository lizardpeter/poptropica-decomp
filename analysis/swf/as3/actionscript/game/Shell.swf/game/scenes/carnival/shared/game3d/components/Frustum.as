package game.scenes.carnival.shared.game3d.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class Frustum extends Component
   {
      
      public var projectionCenter:Point;
      
      public var focus_dist:Number;
      
      public function Frustum(centerX:Number = 0, centerY:Number = 0, focus:Number = -100)
      {
         super();
         this.projectionCenter = new Point(centerX,centerY);
         this.focus_dist = focus;
      }
   }
}

