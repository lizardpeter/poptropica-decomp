package game.scenes.lands.lab1
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import com.poptropica.AppConfig;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.filters.GlowFilter;
   import game.components.entity.Dialog;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.comm.PopResponse;
   import game.managers.ads.AdManagerBrowser;
   import game.proxy.DataStoreRequest;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.scene.template.CameraGroup;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.lands.LandsEvents;
   import game.scenes.lands.shared.IntroPopup;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.monsters.RealmsNpcBuilder;
   import game.scenes.lands.shared.popups.RealmsPopupVideo;
   import game.ui.hud.Hud;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   import game.util.TweenUtils;
   
   public class Lab1 extends PlatformerGameScene
   {
      
      protected var landGroup:LandGroup;
      
      private var _events:LandsEvents;
      
      private var master:Entity;
      
      private var fade:ScreenEffects;
      
      public function Lab1()
      {
         super();
      }
      
      public function poptanium(amount:int = 50) : void
      {
         if(this.landGroup)
         {
            this.landGroup.getPoptanium(amount);
         }
      }
      
      public function experience(amount:int = 50) : void
      {
         if(this.landGroup)
         {
            this.landGroup.getExperience(amount);
         }
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/lands/lab1/";
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.allowLayerGrid = false;
         super.addChildGroup(cameraGroup);
         super.init(container);
      }
      
      override public function load() : void
      {
         _events = super.events as LandsEvents;
         super.load();
      }
      
      override public function loaded() : void
      {
         if(shellApi.profileManager.active.isGuest)
         {
            (shellApi.siteProxy as DataStoreProxyPopBrowser).loadAS2Section("gameplay","Lands","RedirectToRegistration","-200,-200");
            return;
         }
         if(!shellApi.checkEvent("saw_intro_video"))
         {
            fade = new ScreenEffects(overlayContainer,shellApi.camera.viewportWidth,shellApi.camera.viewportHeight);
            fade.fadeToBlack(0);
            this.pause(false);
         }
         this.landGroup = new LandGroup(this);
         this.addChildGroup(this.landGroup);
         this.landGroup.ready.addOnce(this.landLoaded);
         this.landGroup.init(this.landInitComplete);
         var hud:Hud = this.getGroupById("hud") as Hud;
         hud.hideButton("Realms");
      }
      
      private function onRealmsStatus(response:PopResponse) : void
      {
         var membersOnly:Boolean = false;
         var thereWasAnError:Boolean = false;
         trace("Lab1::onRealmsStatus(): response",response.toString());
         var featureIsAvailable:Boolean = true;
         var canAccess:Boolean = true;
         if(response.data)
         {
            if(response.data.hasOwnProperty("feature_status"))
            {
               featureIsAvailable = "off" != response.data.feature_status;
               membersOnly = "members" == response.data.feature_status;
               thereWasAnError = "?" == response.data.feature_status;
               if(thereWasAnError)
               {
               }
               canAccess = membersOnly ? shellApi.profileManager.active.isMember : featureIsAvailable;
            }
         }
         if(!canAccess)
         {
            super.loaded();
            showIntroPopup();
            return;
         }
         this.landGroup.loadFromDatabase();
      }
      
      private function landInitComplete(inProgress:Boolean) : void
      {
         if(inProgress)
         {
            return;
         }
         if(!AppConfig.debug)
         {
            shellApi.siteProxy.retrieve(DataStoreRequest.featureStatusRequest("realms"),this.onRealmsStatus);
         }
         else
         {
            this.landGroup.loadFromDatabase();
         }
      }
      
      private function landLoaded(group:Group) : void
      {
         super.loaded();
         super.shellApi.eventTriggered.add(this.eventTriggered);
         if(shellApi.checkEvent("saw_intro_video"))
         {
            this.landGroup.setBiomeAmbientSound();
         }
         else
         {
            showIntroVideo();
         }
      }
      
      private function eventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var builder:RealmsNpcBuilder = null;
         if(event == "gotItem_hammer")
         {
            if(!shellApi.checkEvent("saw_master_ghost"))
            {
               SceneUtil.lockInput(this,true);
               builder = new RealmsNpcBuilder(this);
               builder.loadMasterBuilder(this.onMasterBuilderLoaded);
            }
            this.landGroup.enableEditing();
            (this.landGroup.gameEntity.get(Audio) as Audio).play("music/important_item.mp3");
         }
         else if(event == "see_scene_edge")
         {
            player.get(Dialog).sayById("seeSceneEdge");
         }
         else if(event == "see_temple")
         {
            player.get(Dialog).sayById("seeTemple");
         }
         else if(event == "fall_in_pit")
         {
            player.get(Dialog).sayById("fallInPit");
         }
         else if(event == "see_anvil")
         {
            if(this.shellApi.checkHasItem("hammer"))
            {
               player.get(Dialog).sayById("seeAnvil");
            }
         }
         else if(event == "see_house")
         {
            if(!this.shellApi.checkEvent("reached_treasure"))
            {
               player.get(Dialog).sayById("seeHouse");
               this.landGroup.getUIGroup().showCreateHint();
            }
         }
         else if(event == "reach_treasure")
         {
            if(!this.shellApi.checkEvent("reached_treasure"))
            {
               this.shellApi.completeEvent("reached_treasure");
            }
         }
         else if(event == "realms_hint")
         {
            if(!this.shellApi.checkEvent("got_realms_hint"))
            {
               player.get(Dialog).sayById("realmsHint");
               this.landGroup.getUIGroup().showRealmsHint();
            }
         }
         else if(event == "master_fade_out")
         {
            SceneUtil.lockInput(this,true);
            TweenUtils.globalTo(this,master.get(Display),2,{"alpha":0},"masterFadeIn",0.5);
            SceneUtil.addTimedEvent(this,new TimedEvent(4,1,this.completeMaster,true));
         }
         else if(event == "firstLineOver")
         {
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function setupMaster(master:Entity) : void
      {
         var display:Display = EntityUtils.getDisplay(master);
         var phantomGlow:GlowFilter = new GlowFilter(10274524,1,10,10,2,1);
         display.displayObject.filters = [phantomGlow];
         display.alpha = 0;
         master.add(new Tween());
      }
      
      private function onMasterBuilderLoaded(e:Entity) : void
      {
         this.master = e;
         this.shellApi.completeEvent("saw_master_ghost");
         var sp:Spatial = e.get(Spatial);
         sp.x = 2200;
         sp.y = 2005;
         ToolTipCreator.addToEntity(e);
         this.setupMaster(e);
         this.shellApi.loadFile(this.landGroup.islandDataURL + "master_dialog.xml",this.masterDialogLoaded);
         this.landGroup.onLeaveScene.addOnce(this.removeMaster);
      }
      
      private function masterDialogLoaded(dialogXML:XML) : void
      {
         var dialogGroup:CharacterDialogGroup = this.getGroupById("characterDialogGroup") as CharacterDialogGroup;
         dialogGroup.addAllDialog(dialogXML,true);
         this.master.get(Tween).to(this.master.get(Display),2,{
            "alpha":0.6,
            "delay":0.5,
            "ease":Sine.easeInOut,
            "onComplete":this.sayMasterFirstLine
         });
      }
      
      private function sayMasterFirstLine() : void
      {
         var dialog:Dialog = master.get(Dialog);
         if(dialog == null)
         {
            SceneUtil.lockInput(this,false);
         }
         else
         {
            dialog.sayById("theHammer");
         }
      }
      
      private function completeMaster() : void
      {
         SceneUtil.lockInput(this,false);
         this.landGroup.getUIGroup().showHammerHint();
         this.player.get(Dialog).sayById("hammerDialog");
         this.shellApi.completeEvent("finished_master_ghost");
         removeMaster();
      }
      
      private function removeMaster() : void
      {
         this.removeEntity(this.getEntityById("masterBuilder"));
      }
      
      private function showIntroVideo() : void
      {
         var popup:RealmsPopupVideo = null;
         if(this.shellApi.adManager && this.shellApi.adManager is AdManagerBrowser)
         {
            AdManagerBrowser(this.shellApi.adManager).handleWrapper(false);
         }
         popup = super.addChildGroup(new RealmsPopupVideo(super.overlayContainer)) as RealmsPopupVideo;
         popup.id = "realmsPopupVideo";
         popup.removed.addOnce(finishedIntroVideo);
      }
      
      private function finishedIntroVideo(popup:RealmsPopupVideo) : void
      {
         fade.fadeFromBlack(1);
         this.unpause();
         this.landGroup.setBiomeAmbientSound();
         shellApi.completeEvent("saw_intro_video");
      }
      
      private function showIntroPopup() : void
      {
         var introPopup:IntroPopup = new IntroPopup(overlayContainer);
         addChildGroup(introPopup);
      }
   }
}

