package game.scenes.hub.balloons.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.geom.Point;
   
   public class BalloonsGrid extends Component
   {
      
      public static const COLUMN_NUM:int = 5;
      
      public static const ROW_NUM:int = 4;
      
      public var data:Vector.<Vector.<BalloonCell>> = new Vector.<Vector.<BalloonCell>>(5);
      
      public function BalloonsGrid($entity:Entity)
      {
         var c:int = 0;
         var r:int = 0;
         var coords:Point = null;
         super();
         var gridSpatial:Spatial = $entity.get(Spatial);
         var cellWidth:Number = gridSpatial.width / 5;
         var cellHeight:Number = gridSpatial.height / 4;
         for(c = 0; c < 5; )
         {
            data[c] = new Vector.<BalloonCell>(4);
            for(r = 0; r < 4; )
            {
               coords = new Point();
               coords.x = gridSpatial.x + cellWidth / 2 + cellWidth * c;
               coords.y = gridSpatial.y + cellHeight / 2 + cellHeight * r;
               data[c][r] = new BalloonCell(c,r,coords);
               r++;
            }
            c++;
         }
      }
   }
}

