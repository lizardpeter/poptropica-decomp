package game.scenes.hub.balloons.components
{
   import ash.core.Component;
   
   public class Balloon extends Component
   {
      
      public var column:int;
      
      public var row:int;
      
      public function Balloon($column:int, $row:int)
      {
         super();
         column = $column;
         row = $row;
      }
   }
}

