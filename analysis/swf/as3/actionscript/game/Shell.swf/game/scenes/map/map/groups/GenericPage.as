package game.scenes.map.map.groups
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Interaction;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.net.URLVariables;
   import flash.text.TextField;
   import game.creators.ui.ButtonCreator;
   import game.data.PlayerLocation;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.ContentRetrievalGroup;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.TextUtils;
   
   public class GenericPage extends IslandPopupPage
   {
      
      protected var _contentType:String = "Island";
      
      protected var _contentRetrievalGroup:ContentRetrievalGroup;
      
      public function GenericPage(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override protected function allXMLAssetsLoaded() : void
      {
         this.setupTitle();
         this.setupDescription();
         this.setupPlayButton();
      }
      
      private function setupTitle() : void
      {
         var title:TextField = this.pageContainer.getChildByName("title") as TextField;
         title = TextUtils.refreshText(title);
         title.text = String(this.pageXML.title);
      }
      
      private function setupDescription() : void
      {
         var description:TextField = this.pageContainer.getChildByName("description") as TextField;
         description = TextUtils.refreshText(description);
         description.text = String(this.pageXML.description);
      }
      
      private function setupPlayButton() : void
      {
         var contentId:String = null;
         var packagedFileState:String = null;
         var clip:MovieClip = this.pageContainer.getChildByName("button_play") as MovieClip;
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this);
         var display:DisplayObjectContainer = Display(entity.get(Display)).displayObject;
         var interaction:Interaction = entity.get(Interaction);
         var textfield:TextField = TextUtils.refreshText(display.getChildByName("description") as TextField);
         textfield.autoSize = "center";
         _contentRetrievalGroup = new ContentRetrievalGroup();
         _contentRetrievalGroup.setupGroup(this,true,this.groupContainer.parent.parent);
         if(this.pageXML.status == "coming_soon")
         {
            textfield.text = "Coming Soon";
         }
         else if(!PlatformUtils.isMobileOS || super.shellApi.dlcManager == null || AppConfig.ignoreDLC)
         {
            textfield.text = "Play";
            interaction.click.add(playClicked);
         }
         else
         {
            contentId = DataUtils.getString(this.pageXML.island);
            packagedFileState = super.shellApi.dlcManager.getPackagedFileState(contentId);
            trace("IslandPage : packaged file state for " + this.pageXML.island + " : " + packagedFileState);
            if(packagedFileState != null)
            {
               if(packagedFileState == "uncompressed" || super.shellApi.dlcManager.isInstalled(contentId))
               {
                  textfield.text = "Play";
                  interaction.click.add(playClicked);
               }
               else if(!super.shellApi.dlcManager.isFree(this.pageXML.island) && !super.shellApi.dlcManager.isPurchased(contentId))
               {
                  textfield.text = "Buy";
                  interaction.click.add(purchaseClicked);
               }
               else if(packagedFileState == "remoteCompressed")
               {
                  textfield.text = "Download And Play";
                  interaction.click.add(downloadClicked);
               }
               else
               {
                  textfield.text = "Play";
                  interaction.click.add(downloadClicked);
               }
            }
         }
      }
      
      protected function purchaseClicked(button:Entity = null) : void
      {
         var contentId:String = DataUtils.getString(this.pageXML.island);
         _contentRetrievalGroup.processComplete.addOnce(retrievalResponse);
         _contentRetrievalGroup.purchaseContent(contentId,_contentType,true);
      }
      
      protected function downloadClicked(button:Entity) : void
      {
         var contentId:String = DataUtils.getString(this.pageXML.island);
         _contentRetrievalGroup.processComplete.addOnce(retrievalResponse);
         _contentRetrievalGroup.downloadContent(contentId,_contentType);
      }
      
      protected function retrievalResponse(success:Boolean = false, content:String = "") : void
      {
         if(success)
         {
            this.returnToIslandAndScene();
         }
      }
      
      private function playClicked(entity:Entity) : void
      {
         (entity.get(Interaction) as Interaction).lock = true;
         this.returnToIslandAndScene();
      }
      
      private function returnToIslandAndScene() : void
      {
         var lastLocation:PlayerLocation = null;
         var island:String = "";
         if(this.pageXML && this.pageXML.island)
         {
            island = String(this.pageXML.island);
         }
         var vars:URLVariables = new URLVariables();
         vars.context = "episode_selected:" + island + ";" + "episode_selected_percentage:" + 0;
         vars.dimensions = {};
         vars.dimensions["episode_selected"] = island;
         vars.dimensions["episode_selected_percentage"] = 0;
         this.shellApi.track("MapIslandPlayed",null,null,null,null,null,null,vars);
         var lastLoc:* = this.shellApi.profileManager.active.lastScene[island];
         if(lastLoc is PlayerLocation)
         {
            lastLocation = lastLoc;
            this.loadSceneAS3OrAS2(island,lastLocation.scene,lastLocation.locX,lastLocation.locY,lastLocation.direction == "L" ? "left" : "right");
         }
         else
         {
            this.shellApi.loadFile(super.shellApi.dataPrefix + "scenes/" + island + "/island.xml",this.islandXMLLoaded);
         }
      }
      
      private function islandXMLLoaded(xml:XML) : void
      {
         if(!xml)
         {
            return;
         }
         var island:String = String(xml.island);
         var firstScene:XML = XML(xml.firstScene);
         var scene:String = String(firstScene.scene);
         var x:Number = Number(firstScene.x);
         var y:Number = Number(firstScene.y);
         var direction:String = String(firstScene.direction);
         this.loadSceneAS3OrAS2(island,scene,x,y,direction);
      }
      
      private function loadSceneAS3OrAS2(island:String, scene:String, x:Number, y:Number, direction:String) : void
      {
         var sceneClass:Class = null;
         if(scene.indexOf(".") > -1)
         {
            trace(this,"loadSceneAS3OrAS2() ::","type = AS3","island =",island,"scene =",scene,"x =",x,"y =",y,"direction =",direction);
            sceneClass = ClassUtils.getClassByName(scene);
            this.shellApi.loadScene(sceneClass,x,y,direction,null,null,onIslandLoadFailure);
         }
         else if(PlatformUtils.inBrowser)
         {
            trace(this,"loadSceneAS3OrAS2() ::","type = AS2","island =",island,"scene =",scene,"x =",x,"y =",y,"direction =",direction);
            island = ProxyUtils.convertIslandToAS2Format(island);
            (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("gameplay",island,scene,x + "," + y);
         }
      }
      
      private function onIslandLoadFailure() : void
      {
         if(_contentRetrievalGroup)
         {
            _contentRetrievalGroup.processComplete.removeAll();
            _contentRetrievalGroup.closePopup();
         }
      }
   }
}

