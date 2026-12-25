package game.scenes.map.map.groups
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Interaction;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import game.creators.ui.ButtonCreator;
   import game.managers.DLCManager;
   import game.managers.ads.AdManagerMobile;
   import game.scene.template.ContentRetrievalGroup;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.TextUtils;
   import game.utils.AdUtils;
   
   public class AdIslandPage extends IslandPopupPage
   {
      
      protected var _contentType:String = "Quest";
      
      protected var _contentRetrievalGroup:ContentRetrievalGroup;
      
      private var _campaignName:String;
      
      private var _contentId:String;
      
      public function AdIslandPage(container:DisplayObjectContainer = null)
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
         var dlcManager:DLCManager = null;
         _campaignName = super.islandFolder.split("/")[1];
         _contentId = AdUtils.convertNameToQuest(_campaignName);
         var clip:MovieClip = this.pageContainer.getChildByName("button_play") as MovieClip;
         clip.gotoAndStop(1);
         var entity:Entity = ButtonCreator.createButtonEntity(clip,this);
         var display:DisplayObjectContainer = Display(entity.get(Display)).displayObject;
         var interaction:Interaction = entity.get(Interaction);
         var textfield:TextField = TextUtils.refreshText(clip.getChildByName("description") as TextField);
         textfield.autoSize = "center";
         _contentRetrievalGroup = new ContentRetrievalGroup();
         _contentRetrievalGroup.setupGroup(this,true,this.groupContainer.parent.parent);
         if(!PlatformUtils.isMobileOS)
         {
            textfield.text = "Play";
            interaction.click.add(playClicked);
         }
         else if(AppConfig.ignoreDLC)
         {
            textfield.text = "Download & Play";
            interaction.click.add(downloadClicked);
         }
         else
         {
            dlcManager = super.shellApi.dlcManager;
            if(dlcManager.isInstalled(_contentId) && !dlcManager.needsValidation(_contentId) && !dlcManager.blockInvalidContent(_contentId))
            {
               textfield.text = "Play";
               interaction.click.add(playClicked);
            }
            else
            {
               textfield.text = "Download & Play";
               interaction.click.add(downloadClicked);
            }
         }
      }
      
      protected function playClicked(entity:Entity) : void
      {
         var islandId:String = null;
         var adManager:AdManagerMobile = AdManagerMobile(super.shellApi.adManager);
         adManager.currentCampaignName = _campaignName;
         if(this.pageXML != null)
         {
            islandId = this.pageXML.island;
         }
         this.loadIsland(islandId);
      }
      
      protected function downloadClicked(button:Entity) : void
      {
         trace("AdIslandPage: downloadClicked: from MMQ: " + _campaignName + " for content: " + _contentId);
         var adManager:AdManagerMobile = AdManagerMobile(super.shellApi.adManager);
         adManager.currentCampaignName = _campaignName;
         adManager.track(_campaignName,"DownloadClicked");
         if(AppConfig.ignoreDLC)
         {
            adManager.loadQuestInterior();
         }
         else
         {
            _contentRetrievalGroup.processComplete.addOnce(this.retrievalResponse);
            _contentRetrievalGroup.downloadContent(_contentId,_contentType);
         }
      }
      
      protected function retrievalResponse(success:Boolean = false, content:String = "") : void
      {
         if(success)
         {
            loadIsland(content);
         }
      }
      
      protected function loadIsland(contentId:String = "") : void
      {
         if(DataUtils.validString(contentId))
         {
            AdManagerMobile(super.shellApi.adManager).loadQuestInterior();
         }
         else
         {
            trace("AdIslandPage: Error: loadIsland: not a valid island id: " + contentId);
            this.onIslandLoadFailure();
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

