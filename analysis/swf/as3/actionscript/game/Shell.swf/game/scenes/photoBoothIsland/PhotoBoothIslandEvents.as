package game.scenes.photoBoothIsland
{
   import game.data.island.IslandEvents;
   import game.scenes.photoBoothIsland.photoBoothScene.PhotoBoothScene;
   import game.scenes.photoBoothIsland.startScreen.StartScreen;
   
   public class PhotoBoothIslandEvents extends IslandEvents
   {
      
      public function PhotoBoothIslandEvents()
      {
         super();
         super.scenes = [PhotoBoothScene,StartScreen];
         super.popups = [];
      }
   }
}

