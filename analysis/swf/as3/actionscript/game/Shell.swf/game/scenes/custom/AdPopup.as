package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.ads.AdData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.SFSceneGroup;
   import game.ui.popup.Popup;
   import game.util.TimelineUtils;
   import game.utils.AdUtils;
   
   public class AdPopup extends Popup
   {
      
      private var _adData:AdData;
      
      private var _questName:String;
      
      private var _baseName:String;
      
      private var _char:Entity;
      
      private var _npcXMLPath:String;
      
      private var _swfPath:String;
      
      public function AdPopup(container:DisplayObjectContainer = null, adData:AdData = null, baseName:String = null)
      {
         _adData = adData;
         _baseName = baseName;
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _questName = AdUtils.convertNameToQuest(_adData.campaign_name);
         super.groupPrefix = "limited/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         _npcXMLPath = _questName + "/" + _baseName + ".xml";
         _swfPath = _questName + "/" + _baseName + ".swf";
         super.loadFiles(new Array(_swfPath,_npcXMLPath));
      }
      
      override public function loaded() : void
      {
         var charGroup:CharacterGroup = null;
         var charGroupNPC:CharacterGroup = null;
         var vTimeline:Entity = null;
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         if(sfSceneGroup != null)
         {
            sfSceneGroup.emotes.getButton().get(Display).visible = false;
         }
         super.screen = MovieClip(super.getAsset(_swfPath,true));
         if(super.screen == null)
         {
            trace("Can\'t find popup: " + _swfPath);
         }
         else
         {
            if(super.screen.content.playerInstance)
            {
               charGroup = new CharacterGroup();
               charGroup.setupGroup(this,super.screen.content.playerInstance,null,null);
               _char = charGroup.createNpcPlayer(onCharLoaded,null,new Point(super.screen.content.playerInstance.x,super.screen.content.playerInstance.y));
            }
            if(super.screen.content.npc && super.getData(_npcXMLPath))
            {
               charGroupNPC = new CharacterGroup();
               charGroupNPC.setupGroup(this,super.screen.content.npc,super.getData(_npcXMLPath));
            }
            vTimeline = TimelineUtils.convertClip(super.screen.content,this);
            TimelineUtils.onLabel(vTimeline,"ending",endpopup);
            super.screen.content.x = super.shellApi.viewportWidth / 2;
            super.screen.content.y = super.shellApi.viewportHeight / 2;
         }
         super.loaded();
      }
      
      private function onCharLoaded(charEntity:Entity = null) : void
      {
         _char.get(Spatial).scaleX = _char.get(Spatial).scaleY = 2;
      }
      
      private function endpopup() : void
      {
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         if(sfSceneGroup != null)
         {
            sfSceneGroup.emotes.getButton().get(Display).visible = true;
         }
         super.shellApi.triggerEvent("AdPopupDone",false,false);
         super.endPopupAnim();
      }
   }
}

