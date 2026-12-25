package game.scenes.virusHunter.pdcLab.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class DoorWalls extends Component
   {
      
      public var doorWalls:Vector.<Entity>;
      
      public function DoorWalls($doorWalls:Vector.<Entity>)
      {
         super();
         doorWalls = $doorWalls;
      }
   }
}

