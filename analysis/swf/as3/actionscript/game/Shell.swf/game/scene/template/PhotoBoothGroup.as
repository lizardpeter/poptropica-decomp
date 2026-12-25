package game.scene.template
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.creators.ui.ToolTipCreator;
   import game.data.ads.AdData;
   import game.data.scene.CameraLayerData;
   import game.data.scene.SceneParser;
   import game.managers.ads.AdManager;
   import game.scene.template.ads.AdBaseGroup;
   import game.scenes.photoBoothIsland.photoBoothScene.PhotoBoothScene;
   
   public class PhotoBoothGroup extends AdBaseGroup
   {
      
      public static const GROUP_ID:String = "PhotoBooth";
      
      private var _layerData:CameraLayerData;
      
      public function PhotoBoothGroup(container:DisplayObjectContainer = null, adManager:AdManager = null)
      {
         super(container,adManager);
         this.id = "PhotoBooth";
      }
      
      public static function enterPhotoBooth(campaignName:String, shellApi:ShellApi) : void
      {
         var newAdData:AdData = null;
         AdManager(shellApi.adManager).track(campaignName,"PhotoBoothEntered");
         var oldAdData:AdData = AdManager(shellApi.adManager).getAdDataByCampaign(campaignName);
         if(oldAdData)
         {
            trace("PhotoBoothGroup: creating interior campaign for " + campaignName);
            newAdData = new AdData();
            newAdData.campaign_type = "Photo Booth Interior";
            newAdData.campaign_name = campaignName;
            newAdData.clickURL = oldAdData.clickURL;
            newAdData.offMain = true;
            newAdData.island = "PhotoBoothIsland";
            newAdData.suffix = oldAdData.suffix;
            AdManager(shellApi.adManager).makeAdDataCampaignsActive(newAdData);
            shellApi.loadScene(PhotoBoothScene);
         }
         else
         {
            trace("PhotoBoothGroup: Can\'t find campaign data for " + campaignName);
         }
      }
      
      override public function prepAdGroup(scene:PlatformerGameScene) : Boolean
      {
         super.prepAdGroup(scene);
         if(_parentScene.getGroupById("PhotoBooth") == null)
         {
            if(String(_parentScene.sceneData.data).indexOf("photo_booth.xml") != -1)
            {
               _adManager.track("AdInventory","AdSpotPresented",_adManager.photoBoothType);
               if(_adManager.adTypes.indexOf(_adManager.photoBoothType) != -1)
               {
                  _adData = _adManager.getAdData(_adManager.photoBoothType,false,true);
                  if(_adData != null)
                  {
                     shellApi.loadFile(shellApi.dataPrefix + _parentScene.groupPrefix + "photo_booth.xml",photoBoothXMLLoaded);
                     return true;
                  }
               }
            }
         }
         trace("PhotoBoothGroup :: no photo booth to display");
         return false;
      }
      
      private function photoBoothXMLLoaded(sceneXML:XML) : Boolean
      {
         var parser:SceneParser = null;
         var layerData:CameraLayerData = null;
         if(super.sceneXMLLoaded(sceneXML))
         {
            _adManager.track(_adData.campaign_name,"PhotoBoothImpression",_adData.campaign_type);
            parser = new SceneParser();
            _sceneData = parser.parse(sceneXML,shellApi);
            layerData = _sceneData.layers["PhotoBooth"]["default"];
            this._offsetX = layerData.offsetX;
            this._offsetY = layerData.offsetY;
            groupPrefix = "limited/" + _adData.campaign_name + "/";
            _parentScene.sceneDataManager.loadSceneConfiguration("scene.xml",groupPrefix,mergeSceneFiles);
            return true;
         }
         this.ready.dispatch(this);
         return false;
      }
      
      private function mergeSceneFiles(files:Array) : void
      {
         _parentScene.sceneDataManager.mergeSceneFiles(files,groupPrefix,_parentScene.groupPrefix,mergeProcessor);
         this.ready.dispatch(this);
      }
      
      override protected function processClipByName(name:String, addedChild:MovieClip) : void
      {
         var entity:Entity = null;
         var display:Display = null;
         var interaction:Interaction = null;
         super.processClipByName(name,addedChild);
         var _loc6_:String = name;
         if("photoBoothDoor" === _loc6_)
         {
            entity = new Entity();
            entity.add(new Spatial(addedChild.x,addedChild.y));
            display = new Display(addedChild);
            entity.add(display);
            entity.add(new Id(name));
            display.isStatic = true;
            entity.add(new Sleep());
            display.alpha = 0;
            this._parentScene.addEntity(entity);
            ToolTipCreator.addToEntity(entity,"click","Enter");
            interaction = InteractionCreator.addToEntity(entity,["click"],addedChild);
            interaction.click.add(doClick);
         }
      }
      
      private function doClick(clickedEntity:Entity) : void
      {
         enterPhotoBooth(_adData.campaign_name,super.shellApi);
      }
   }
}

