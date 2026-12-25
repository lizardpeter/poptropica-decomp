package game.scene.template.ads
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import game.components.entity.Sleep;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.ads.CampaignData;
   import game.data.scene.CameraLayerData;
   import game.data.scene.SceneParser;
   import game.managers.ads.AdManager;
   import game.scene.template.PlatformerGameScene;
   import game.ui.showItem.ShowItem;
   import game.util.SceneUtil;
   
   public class AdVendorCartGroup extends AdBaseGroup
   {
      
      public static const GROUP_ID:String = "VendorCartGroup";
      
      private var _fullPrefix:String;
      
      private var _layerData:CameraLayerData;
      
      private var _cards:Vector.<String>;
      
      private var _cardCount:int;
      
      public function AdVendorCartGroup(container:DisplayObjectContainer = null, adManager:AdManager = null)
      {
         super(container,adManager);
         this.id = "VendorCartGroup";
      }
      
      override public function prepAdGroup(scene:PlatformerGameScene) : Boolean
      {
         super.prepAdGroup(scene);
         if(_parentScene.getGroupById("VendorCartGroup") == null)
         {
            if(String(_parentScene.sceneData.data).indexOf("vendor_cart.xml") != -1)
            {
               _adManager.track("AdInventory","AdSpotPresented",_adManager.vendorCartType);
               if(_adManager.adTypes.indexOf(_adManager.vendorCartType) != -1)
               {
                  _adData = _adManager.getAdData(_adManager.vendorCartType,false,true);
                  if(_adData != null)
                  {
                     shellApi.loadFile(shellApi.dataPrefix + _parentScene.groupPrefix + "vendor_cart/" + "scene.xml",sceneXMLLoaded);
                     return true;
                  }
               }
            }
         }
         trace("AdVendorCart :: no vendor cart to display");
         return false;
      }
      
      override protected function sceneXMLLoaded(sceneXML:XML) : Boolean
      {
         var parser:SceneParser = null;
         if(super.sceneXMLLoaded(sceneXML))
         {
            _adManager.track(_adData.campaign_name,"AdImpression",_adData.campaign_type);
            parser = new SceneParser();
            _sceneData = parser.parse(sceneXML,shellApi);
            _layerData = _sceneData.layers["vendorCart"]["default"];
            groupPrefix = "limited/" + _adData.campaign_name + "/";
            super.loadFiles(["interactive.swf","background.swf"],false,true,mergeSceneFiles);
            return true;
         }
         this.groupReady();
         return false;
      }
      
      private function mergeSceneFiles() : void
      {
         var i:int = 0;
         this._offsetX = _layerData.offsetX;
         this._offsetY = _layerData.offsetY;
         _parentScene.sceneDataManager.mergeSceneFiles(["interactive.swf","background.swf"],groupPrefix,_parentScene.groupPrefix,mergeProcessor);
         var cardData:CampaignData = AdManager(shellApi.adManager).getActiveCampaign(_adData.campaign_name);
         if(cardData)
         {
            if(shellApi.profileManager.active.gender == "male")
            {
               _cards = cardData.boycards;
            }
            else
            {
               _cards = cardData.girlcards;
            }
            for(i = _cards.length - 1; i != -1; )
            {
               if(shellApi.checkHasItem(_cards[i],"custom"))
               {
                  _cards.splice(i,1);
               }
               i--;
            }
         }
         this.groupReady();
      }
      
      override protected function processClipByName(name:String, addedChild:MovieClip) : void
      {
         var entity:Entity = null;
         var display:Display = null;
         var interaction:Interaction = null;
         super.processClipByName(name,addedChild);
         var _loc6_:String = name;
         if("hotspot" === _loc6_)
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
            ToolTipCreator.addToEntity(entity);
            interaction = InteractionCreator.addToEntity(entity,["click"],addedChild);
            interaction.click.add(doClick);
         }
      }
      
      private function doClick(clickedEntity:Entity) : void
      {
         _adManager.track(_adData.campaign_name,"VendorCartClicked");
         if(_cards != null && _cards.length != 0)
         {
            trace(this," :: vendor cart awarding cards: " + _cards);
            _cardCount = _cards.length;
            SceneUtil.lockInput(_parentScene,true);
            awardCards();
         }
         else
         {
            trace(this," :: vendor cart clicked: " + _adData.clickURL);
            if(_adData.clickURL != null)
            {
               navigateToURL(new URLRequest(_adData.clickURL),"_blank");
            }
         }
      }
      
      private function awardCards(e:Event = null) : void
      {
         var cardID:String = null;
         var timedEvent:TimedEvent = null;
         if(_cards.length != 0)
         {
            cardID = _cards.shift();
            if(cardID.substr(0,1) == " ")
            {
               cardID = cardID.substr(1);
            }
            shellApi.getItem(cardID,"custom",true);
            timedEvent = new TimedEvent(0.25,1,awardCards);
            SceneUtil.addTimedEvent(_parentScene,timedEvent);
            ShowItem(_parentScene.getGroupById("showItemGroup")).transitionComplete.addOnce(gotCard);
         }
      }
      
      private function gotCard() : void
      {
         _cardCount--;
         if(_cardCount == 0)
         {
            SceneUtil.lockInput(_parentScene,false);
            if(_adData.clickURL != null)
            {
               navigateToURL(new URLRequest(_adData.clickURL),"_blank");
            }
         }
      }
   }
}

