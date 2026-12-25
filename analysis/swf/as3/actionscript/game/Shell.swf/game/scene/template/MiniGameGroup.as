package game.scene.template
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.scene.CameraLayerData;
   import game.data.scene.SceneParser;
   import game.managers.ads.AdManager;
   import game.scene.template.ads.AdBaseGroup;
   
   public class MiniGameGroup extends AdBaseGroup
   {
      
      public static const GROUP_ID:String = "MiniGame";
      
      public function MiniGameGroup(container:DisplayObjectContainer = null, adManager:AdManager = null)
      {
         super(container,adManager);
         this.id = "MiniGame";
      }
      
      override public function prepAdGroup(scene:PlatformerGameScene) : Boolean
      {
         super.prepAdGroup(scene);
         if(_parentScene.getGroupById("MiniGame") == null)
         {
            if(String(_parentScene.sceneData.data).indexOf("mini_game.xml") != -1)
            {
               _adManager.track("AdInventory","AdSpotPresented",_adManager.miniGameType);
               if(_adManager.adTypes.indexOf(_adManager.miniGameType) != -1)
               {
                  _adData = _adManager.getAdData(_adManager.miniGameType,true,true);
                  if(_adData != null)
                  {
                     shellApi.loadFile(shellApi.dataPrefix + _parentScene.groupPrefix + "mini_game.xml",miniGameXMLLoaded);
                     return true;
                  }
               }
            }
         }
         trace("MiniGameGroup :: no mini game to display");
         return false;
      }
      
      private function miniGameXMLLoaded(sceneXML:XML) : Boolean
      {
         var parser:SceneParser = null;
         var layerData:CameraLayerData = null;
         if(super.sceneXMLLoaded(sceneXML))
         {
            _adManager.track(_adData.campaign_name,"MiniGameImpression",_adData.campaign_type);
            parser = new SceneParser();
            _sceneData = parser.parse(sceneXML,shellApi);
            layerData = _sceneData.layers["MiniGame"]["default"];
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
         super.processClipByName(name,addedChild);
      }
   }
}

