package game.scenes.lands.review
{
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.world.LandSceneData;
   import game.scenes.lands.shared.world.LandWorldManager;
   
   public class ReviewSceneBuilder
   {
      
      private var landData:LandGameData;
      
      private var worldMgr:LandWorldManager;
      
      private var onSceneBuilt:Function;
      
      public function ReviewSceneBuilder(worldMgr:LandWorldManager, gameData:LandGameData)
      {
         super();
         this.worldMgr = worldMgr;
         this.landData = gameData;
      }
      
      public function getWorldManager() : LandWorldManager
      {
         return this.worldMgr;
      }
      
      public function tryBuildScene(onBuilt:Function = null) : void
      {
         var sceneData:LandSceneData = this.worldMgr.curSceneData;
         this.landData.worldRandoms.refreshMaps();
         if(sceneData == null && this.worldMgr.curRealm.hasSavedData(this.worldMgr.curLoc.x))
         {
            this.onSceneBuilt = onBuilt;
            if(this.worldMgr.tryLoadCurScene(this.worldMgr.curLoc.x,0,this.sceneDataReady))
            {
               Review.Shell.logWWW("Loading scene data: " + this.worldMgr.curLoc.x);
               return;
            }
         }
         if(sceneData && sceneData.hasTileData())
         {
            sceneData.fillSceneMaps(this.landData.tileMaps);
            if(Boolean(onBuilt))
            {
               onBuilt(true);
            }
         }
         else if(Boolean(onBuilt))
         {
            onBuilt(false);
         }
      }
      
      private function sceneDataReady(sceneData:LandSceneData, success:Boolean) : void
      {
         Review.Shell.logWWW("data loaded from server: " + sceneData.xmlData);
         if(sceneData.hasTileData())
         {
            sceneData.fillSceneMaps(this.landData.tileMaps);
            if(Boolean(this.onSceneBuilt))
            {
               this.onSceneBuilt(true);
            }
         }
         else if(Boolean(this.onSceneBuilt))
         {
            this.onSceneBuilt(false);
         }
      }
   }
}

