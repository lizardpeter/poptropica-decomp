package game.scenes.lands.review
{
   import flash.geom.ColorTransform;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.classes.LandAssetLoader;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.world.LandRealmData;
   import game.scenes.lands.shared.world.LandWorldManager;
   import game.scenes.lands.shared.world.PendingWorldSource;
   
   public class RealmPainter
   {
      
      private var curSceneId:int;
      
      private var curSceneNum:int;
      
      private var totalScenes:int;
      
      private var curRealm:LandRealmData;
      
      private var onRealmDisplayed:Function;
      
      private var builder:ReviewSceneBuilder;
      
      private var assetLoader:LandAssetLoader;
      
      private var gameData:LandGameData;
      
      private var realmDisplay:RealmDisplay;
      
      private var reviewUI:ReviewUI;
      
      public function RealmPainter(review:ReviewUI, worldMgr:LandWorldManager, display:RealmDisplay, assetLoader:LandAssetLoader, gameData:LandGameData)
      {
         super();
         this.reviewUI = review;
         this.realmDisplay = display;
         this.gameData = gameData;
         this.assetLoader = assetLoader;
         this.builder = new ReviewSceneBuilder(worldMgr,gameData);
      }
      
      public function set currentRealm(realm:LandRealmData) : void
      {
         this.curRealm = realm;
      }
      
      public function displayAllScenes(realm:LandRealmData = null, onComplete:Function = null) : void
      {
         var source:PendingWorldSource = null;
         if(realm != null)
         {
            this.curRealm = realm;
         }
         if(onComplete != null)
         {
            this.onRealmDisplayed = onComplete;
         }
         if(this.curRealm != null)
         {
            this.totalScenes = curRealm.getSceneCount();
            this.curSceneNum = 0;
            this.curSceneId = -1;
            this.realmDisplay.lock();
            source = this.builder.getWorldManager().worldSource as PendingWorldSource;
            if(source != null)
            {
               source.loadPendingScenes(this.curRealm,this.scenesLoaded);
            }
            else
            {
               this.displayNextScene();
            }
         }
         else if(Boolean(onComplete))
         {
            onComplete();
         }
      }
      
      private function scenesLoaded(success:Boolean) : void
      {
         this.displayNextScene();
      }
      
      public function cancelDisplay() : void
      {
      }
      
      private function displayCurrentScene() : void
      {
         this.curSceneNum++;
         this.reviewUI.showMessage("Painting scene id: " + this.curSceneId + "  (" + this.curSceneNum + "/" + this.totalScenes + ")");
         this.curRealm.setCurLocation(this.curSceneId,0);
         this.builder.tryBuildScene(this.onSceneBuilt);
      }
      
      private function onSceneBuilt(success:Boolean) : void
      {
         if(!success)
         {
            this.reviewUI.showMessage("NO SCENE DATA. SKIPPING SCENE");
            this.displayNextScene();
         }
         else
         {
            if(this.assetLoader.loadMapDecals(this.gameData.tileMaps,this.drawScene))
            {
               return;
            }
            this.drawScene();
         }
      }
      
      private function drawScene() : void
      {
         var layer:TileLayer = this.gameData.getBGLayer();
         var rc:RenderContext = layer.getRenderContext();
         rc.clearContext();
         layer.renderReview();
         rc.viewBitmap.colorTransform(rc.viewBitmap.rect,new ColorTransform(1,1,1,0.7));
         layer = this.gameData.getFGLayer();
         layer.renderReview();
         this.realmDisplay.drawScene(rc.viewBitmap);
         this.displayNextScene();
      }
      
      private function displayNextScene() : void
      {
         var sceneMap:Array = this.curRealm.sceneMap;
         while(true)
         {
            this.curSceneId++;
            if(this.curSceneId >= sceneMap.length)
            {
               break;
            }
            if(this.curRealm.hasSceneData(this.curSceneId) || this.curRealm.hasSavedData(this.curSceneId))
            {
               this.displayCurrentScene();
               return;
            }
         }
         if(this.onRealmDisplayed != null)
         {
            this.onRealmDisplayed();
            this.realmDisplay.unlock();
         }
      }
   }
}

