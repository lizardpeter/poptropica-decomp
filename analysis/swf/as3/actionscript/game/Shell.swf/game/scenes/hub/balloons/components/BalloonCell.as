package game.scenes.hub.balloons.components
{
   import ash.core.Entity;
   import flash.geom.Point;
   
   public class BalloonCell
   {
      
      public var column:int;
      
      public var row:int;
      
      public var coords:Point;
      
      public var playerId:int;
      
      public var balloon:Entity;
      
      public function BalloonCell($column:int, $row:int, $coords:Point)
      {
         super();
         column = $column;
         row = $row;
         coords = $coords;
      }
      
      public function clear() : void
      {
         playerId = 0;
         if(balloon)
         {
            balloon.group.removeEntity(balloon);
         }
      }
   }
}

