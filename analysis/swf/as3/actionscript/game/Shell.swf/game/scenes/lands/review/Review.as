package game.scenes.lands.review
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.system.Security;
   import game.data.scene.SceneParser;
   import game.scene.template.CameraGroup;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.systems.InputManagerSystem;
   import game.scenes.lands.shared.world.LandRealmData;
   import game.scenes.lands.shared.world.PendingWorldSource;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   
   public class Review extends Scene
   {
      
      public static var Shell:ShellApi;
      
      private var master:Entity;
      
      private var fade:ScreenEffects;
      
      private var reviewUI:ReviewUI;
      
      private var realmPainter:RealmPainter;
      
      private var realmDisplay:RealmDisplay;
      
      private var assetGroup:ReviewAssetGroup;
      
      private var inputMgr:InputManager;
      
      private var realmIterator:RealmIterator;
      
      public function Review()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/lands/review/";
         super.init(container);
         this.load();
         this.shellApi.defaultCursor = "target";
         Review.Shell = this.shellApi;
      }
      
      override public function load() : void
      {
         this.initInputEntity();
         super.shellApi.fileLoadComplete.addOnce(this.loadSceneAssets);
         super.loadFiles(["scene.xml"]);
      }
      
      protected function loadSceneAssets() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         super.shellApi.fileLoadComplete.addOnce(this.loadUI);
         super.loadFiles(super.sceneData.assets);
      }
      
      private function loadUI() : void
      {
         this.reviewUI = new ReviewUI(this,this.inputMgr);
         this.reviewUI.load(this.onUILoaded);
      }
      
      private function onUILoaded() : void
      {
         this.reviewUI.reviewPane.onApprove = this.approveCurrentRealm;
         this.reviewUI.reviewPane.onNext = this.advanceRealm;
         this.reviewUI.reviewPane.onReject = this.rejectCurrentRealm;
         this.reviewUI.reviewPane.onRefreshPending = this.loadPendingWorlds;
         this.reviewUI.onLocalLoad = this.loadLocalWorld;
         this.reviewUI.reviewPane.onPopularize = this.popularizeRealm;
         this.assetGroup = new ReviewAssetGroup(this);
         this.assetGroup.onGalaxyLoaded.add(this.onGalaxyLoaded);
         this.addChildGroup(this.assetGroup);
         this.assetGroup.ready.add(this.assetGroupReady);
         this.assetGroup.init();
         Security.loadPolicyFile("https://s3.amazonaws.com/poptropica-realms-thumbnails/crossdomain.xml");
      }
      
      private function assetGroupReady(group:Group) : void
      {
         this.loaded();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.addSystem(new InputManagerSystem(),1);
         this.realmIterator = new RealmIterator(this.assetGroup.worldMgr.galaxy);
         this.realmDisplay = new RealmDisplay(this.inputMgr,this.groupContainer);
         this.realmPainter = new RealmPainter(this.reviewUI,this.assetGroup.worldMgr,this.realmDisplay,this.assetGroup.assetLoader,this.assetGroup.gameData);
         this.assetGroup.loadPendingWorlds();
      }
      
      protected function createBackground() : void
      {
         var backgroundClip:Sprite = new Sprite();
         var g:Graphics = backgroundClip.graphics;
         g.beginFill(11184810,1);
         g.drawRect(0,0,1000,1000);
         g.endFill();
         this.groupContainer.addChild(backgroundClip);
         var e:Entity = new Entity().add(new Id("background"),Id).add(new Spatial(),Spatial).add(new Display(backgroundClip),Display);
         this.addEntity(e);
      }
      
      protected function addCamera() : void
      {
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.allowLayerGrid = false;
         var offsetCameraPosition:Boolean = true;
         if(super.sceneData.cameraLimits == null)
         {
            offsetCameraPosition = false;
            super.sceneData.cameraLimits = new Rectangle(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         }
         cameraGroup.setupScene(this,1,offsetCameraPosition);
      }
      
      public function loadLocalWorld() : void
      {
         this.assetGroup.loadLocalWorld();
      }
      
      public function loadPendingWorlds() : void
      {
         this.assetGroup.reloadPendingWorlds();
      }
      
      public function onGalaxyLoaded(success:Boolean) : void
      {
         if(success)
         {
            if(this.realmIterator.getRealmCount() == 0)
            {
               this.reviewUI.showMessage("NO PENDING REALMS.");
               this.realmDisplay.clear();
               this.unlockScreen();
               this.reviewUI.lockInput();
            }
            else
            {
               this.realmIterator.reset();
               this.displayCurrentRealm();
            }
            this.reviewUI.setTotalPending((this.assetGroup.worldMgr.worldSource as PendingWorldSource).totalPendingRealms);
         }
         else
         {
            this.reviewUI.showMessage("Error: could not fetch pending realms.");
            this.realmDisplay.clear();
            this.unlockScreen();
            this.reviewUI.lockInput();
         }
      }
      
      public function onIteratorEnd() : void
      {
         var source:PendingWorldSource = this.assetGroup.worldMgr.worldSource as PendingWorldSource;
         if(source == null)
         {
            this.shellApi.logWWW("major error: no pending world source.");
            this.realmIterator.reset();
            this.displayCurrentRealm();
         }
         else
         {
            this.shellApi.logWWW("No cached pending realms. Attempting to load more.");
            source.advancePage(this.onGalaxyLoaded);
         }
      }
      
      public function displayCurrentRealm() : void
      {
         var curRealm:LandRealmData = this.realmIterator.currentRealm;
         if(curRealm == null)
         {
            this.reviewUI.showMessage("Error: current realm is null");
            this.reviewUI.lockInput();
            return;
         }
         this.realmDisplay.clear();
         this.reviewUI.displayRealm(curRealm);
         if(!curRealm.hasSavedScenes())
         {
            this.autoRejectRealm();
            return;
         }
         this.lockScreen();
         if(this.assetGroup.prepareCurrentRealm())
         {
            this.realmPainter.displayAllScenes(curRealm,this.onRealmPainted);
         }
         else
         {
            this.reviewUI.showMessage("Loading realm biome...");
            this.assetGroup.onBiomeChanged.addOnce(Command.create(this.realmPainter.displayAllScenes,curRealm,this.onRealmPainted));
         }
      }
      
      private function onRealmPainted() : void
      {
         this.reviewUI.showMessage("All scenes painted.");
         this.unlockScreen();
      }
      
      private function lockScreen() : void
      {
         this.reviewUI.lockInput();
         SceneUtil.lockInput(this,true);
      }
      
      private function unlockScreen() : void
      {
         this.reviewUI.unlockInput();
         SceneUtil.lockInput(this,false);
      }
      
      public function rejectCurrentRealm() : void
      {
         this.lockScreen();
         var worldSource:PendingWorldSource = this.assetGroup.worldMgr.worldSource as PendingWorldSource;
         if(worldSource == null)
         {
            return;
         }
         worldSource.rejectRealm(this.realmIterator.currentRealm.id,this.onRealmRejected);
         this.reviewUI.showMessage("attempting to reject...");
      }
      
      public function autoRejectRealm() : void
      {
         this.lockScreen();
         var worldSource:PendingWorldSource = this.assetGroup.worldMgr.worldSource as PendingWorldSource;
         if(worldSource == null)
         {
            return;
         }
         worldSource.rejectRealm(this.realmIterator.currentRealm.id,this.onRealmAutoRejected);
         this.reviewUI.showMessage("realm has no scenes. rejecting and advancing...");
      }
      
      public function approveCurrentRealm() : void
      {
         this.lockScreen();
         var worldSource:PendingWorldSource = this.assetGroup.worldMgr.worldSource as PendingWorldSource;
         if(worldSource == null)
         {
            return;
         }
         worldSource.approveRealm(this.realmIterator.currentRealm.id,this.onRealmApproved);
         this.reviewUI.showMessage("attempting to approve...");
      }
      
      private function onRealmApproved(success:Boolean) : void
      {
         if(!success)
         {
            this.reviewUI.showMessage("ERROR: realm not approved.");
            this.unlockScreen();
         }
         else
         {
            this.reviewUI.showMessage("Realm approved. fetching next realm.");
            this.advanceRealm();
         }
         this.reviewUI.setTotalPending((this.assetGroup.worldMgr.worldSource as PendingWorldSource).totalPendingRealms);
      }
      
      private function onRealmAutoRejected(success:Boolean) : void
      {
         if(!success)
         {
            this.reviewUI.showMessage("ERROR: realm not rejected.");
         }
         else
         {
            this.reviewUI.showMessage("Realm rejected. fetching next realm.");
         }
         this.reviewUI.setTotalPending((this.assetGroup.worldMgr.worldSource as PendingWorldSource).totalPendingRealms);
         this.advanceRealm();
      }
      
      private function onRealmRejected(success:Boolean) : void
      {
         if(!success)
         {
            this.reviewUI.showMessage("ERROR: realm not rejected.");
            this.unlockScreen();
         }
         else
         {
            this.reviewUI.showMessage("Realm rejected. fetching next realm.");
            this.advanceRealm();
         }
         this.reviewUI.setTotalPending((this.assetGroup.worldMgr.worldSource as PendingWorldSource).totalPendingRealms);
      }
      
      public function advanceRealm() : void
      {
         if(this.realmIterator.advanceRealm())
         {
            this.displayCurrentRealm();
         }
         else
         {
            this.shellApi.logWWW("No more realms. Fetching next page...");
            this.onIteratorEnd();
         }
      }
      
      public function popularizeRealm() : void
      {
         var worldSource:PendingWorldSource = this.assetGroup.worldMgr.worldSource as PendingWorldSource;
         if(worldSource == null)
         {
            return;
         }
         worldSource.markPopular(this.realmIterator.currentRealm.id,this.onRealmPopularized);
         this.reviewUI.showMessage("attempting to set popularity...");
         this.approveCurrentRealm();
      }
      
      public function onRealmPopularized(success:Boolean) : void
      {
         if(success)
         {
            this.reviewUI.showMessage("realm popularity set.");
         }
         else
         {
            this.reviewUI.showMessage("error: realm popularity could not be set.");
         }
      }
      
      private function initInputEntity() : void
      {
         this.inputMgr = new InputManager();
         var e:Entity = new Entity().add(this.inputMgr,InputManager);
         this.addEntity(e);
      }
      
      override public function destroy() : void
      {
         this.realmDisplay.destroy();
         super.destroy();
      }
   }
}

