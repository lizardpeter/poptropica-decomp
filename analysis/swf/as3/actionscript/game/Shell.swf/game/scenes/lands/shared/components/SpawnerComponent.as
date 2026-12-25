package game.scenes.lands.shared.components
{
   import ash.core.Component;
   
   public class SpawnerComponent extends Component
   {
      
      public var maxMonsters:int = 12;
      
      public var monsterCount:int = 0;
      
      public var spawnTestRate:int = 16;
      
      public var waitTime:int = 0;
      
      public function SpawnerComponent()
      {
         super();
      }
   }
}

