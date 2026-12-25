package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import game.scenes.lands.shared.classes.LandGameData;
   
   public class LandGameComponent extends Component
   {
      
      public var gameData:LandGameData;
      
      public function LandGameComponent(gameData:LandGameData)
      {
         super();
         this.gameData = gameData;
      }
   }
}

