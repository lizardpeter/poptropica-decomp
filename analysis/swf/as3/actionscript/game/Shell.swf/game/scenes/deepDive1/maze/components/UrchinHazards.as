package game.scenes.deepDive1.maze.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class UrchinHazards extends Component
   {
      
      public var allUrchinHazards:Vector.<Entity> = new Vector.<Entity>();
      
      public var player:Entity;
      
      public function UrchinHazards()
      {
         super();
      }
   }
}

