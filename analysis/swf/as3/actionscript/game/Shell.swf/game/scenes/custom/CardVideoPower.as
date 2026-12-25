package game.scenes.custom
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.adparts.parts.AdVideo;
   import game.components.entity.Dialog;
   import game.components.entity.character.BitmapCharacter;
   import game.components.timeline.Timeline;
   import game.data.animation.entity.character.Grief;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.nodes.entity.character.NpcNode;
   import game.scene.template.ads.AdVideoGroup;
   import game.ui.popup.Popup;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class CardVideoPower extends Popup
   {
      
      private var _videoGroup:AdVideoGroup;
      
      private var _videoEntity:Entity;
      
      private var _timeline:Entity;
      
      public function CardVideoPower()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = false;
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         if(super.data.swfPath.substr(0,7) != "limited")
         {
            super.data.swfPath = "limited/" + super.data.swfPath;
         }
         super.loadFiles(new Array(super.data.swfPath));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         _timeline = TimelineUtils.convertClip(super.screen.content,this);
         TimelineUtils.onLabel(_timeline,"ending",endPopup);
         TimelineUtils.onLabel(_timeline,"startVideo",startVideo);
         _videoGroup = AdVideoGroup(super.shellApi.sceneManager.currentScene.groupManager.getGroupById("AdVideoGroup"));
         if(_videoGroup == null)
         {
            _videoGroup = new AdVideoGroup();
         }
         var videoData:Object = {};
         videoData.width = super.data.videoWidth;
         videoData.height = super.data.videoHeight;
         videoData.videoFile = super.data.video;
         _videoEntity = _videoGroup.setupAutoCardVideo(this,super.screen.content.popupVideo,super.screen.content,videoData);
         SceneUtil.lockInput(this,true);
         super.loaded();
      }
      
      private function startVideo() : void
      {
         var lookData:LookData = null;
         var lookAspect:LookAspectData = null;
         var npcList:NodeList = null;
         var npcNode:NpcNode = null;
         _videoEntity.get(AdVideo).fnClick();
         var _loc5_:* = super.data.event;
         if("ConstantineSteal" === _loc5_)
         {
            lookData = new LookData();
            lookAspect = new LookAspectData("item","ad_muppets2_burglarbag");
            lookData.applyAspect(lookAspect);
            lookAspect = new LookAspectData("marks","ad_constantine_mole");
            lookData.applyAspect(lookAspect);
            SkinUtils.applyLook(super.shellApi.player,lookData,false);
            npcList = this.systemManager.getNodeList(NpcNode);
            npcNode = npcList.head;
            while(npcNode)
            {
               if(!npcNode.entity.has(BitmapCharacter))
               {
                  CharUtils.getPart(npcNode.entity,"hair").get(Display).visible = false;
                  CharUtils.getPart(npcNode.entity,"facial").get(Display).visible = false;
                  CharUtils.getPart(npcNode.entity,"marks").get(Display).visible = false;
               }
               npcNode = npcNode.next;
            }
         }
      }
      
      public function doneVideo() : void
      {
         _timeline.get(Timeline).play();
         _videoEntity.get(AdVideo).fnDispose();
         _videoGroup.removeEntity(_videoEntity);
      }
      
      private function endPopup() : void
      {
         var npcList:NodeList = null;
         var npcNode:NpcNode = null;
         var _loc3_:* = super.data.event;
         if("ConstantineSteal" === _loc3_)
         {
            super.shellApi.player.get(Dialog).say("Heh, heh, heh.");
            npcList = this.systemManager.getNodeList(NpcNode);
            npcNode = npcList.head;
            while(npcNode)
            {
               if(!npcNode.entity.has(BitmapCharacter))
               {
                  CharUtils.setAnim(npcNode.entity,Grief);
               }
               npcNode = npcNode.next;
            }
         }
         super.endPopupAnim();
      }
   }
}

