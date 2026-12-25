package game.scenes.carnival.mainStreet
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Door;
   import game.components.hit.Zone;
   import game.creators.ui.ButtonCreator;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.scene.DoorData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carnival.CarnivalEvents;
   import game.scenes.carnival.midwayDay.MidwayDay;
   import game.scenes.carnival.midwayEmpty.MidwayEmpty;
   import game.scenes.carnival.midwayEvening.MidwayEvening;
   import game.scenes.carnival.midwayNight.MidwayNight;
   import game.scenes.carnival.shared.popups.NewspaperPopup;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class MainStreet extends PlatformerGameScene
   {
      
      private var _events:CarnivalEvents;
      
      private var gCampaignName:String = "MonsterCarnival";
      
      private var _woman:Entity;
      
      private var _man:Entity;
      
      private var _father:Entity;
      
      private var _junior:Entity;
      
      private var _edgar:Entity;
      
      private var _doormidway:Entity;
      
      private var _edgarSpeakZoneEntity:Entity;
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/mainStreet/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addDoors(audioGroup:AudioGroup, data:XML = null) : void
      {
         var doorMidway:Entity = null;
         var doorData:DoorData = null;
         super.addDoors(audioGroup,data);
         doorMidway = super.getEntityById("doorMidway");
         doorData = Door(doorMidway.get(Door)).data.connectingSceneDoors["exitRight"];
         if(this.shellApi.checkEvent("set_morning"))
         {
            doorData.destinationScene = ClassUtils.getNameByObject(MidwayEmpty);
         }
         else if(this.shellApi.checkEvent("set_night"))
         {
            super.removeEntity(super.getEntityById("doorApothecary"),true);
            doorData.destinationScene = ClassUtils.getNameByObject(MidwayNight);
         }
         else if(this.shellApi.checkEvent("set_evening"))
         {
            doorData.destinationScene = ClassUtils.getNameByObject(MidwayEvening);
         }
         else
         {
            doorData.destinationScene = ClassUtils.getNameByObject(MidwayDay);
         }
      }
      
      override public function loaded() : void
      {
         var edgarSpeakZone:Zone = null;
         super.loaded();
         _woman = super.getEntityById("woman");
         _man = super.getEntityById("man");
         _father = super.getEntityById("father");
         _junior = super.getEntityById("junior");
         _edgar = super.getEntityById("edgar");
         _doormidway = super.getEntityById("doorMidway");
         super.shellApi.eventTriggered.add(handleEventTriggered);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).smoke_mc,this);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).open_mc,this);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).sign_mc,this);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).apoth_mc,this);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).sundae_mc,this);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).icecream_mc,this);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).sign_night_mc,this);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).apoth_night_mc,this);
         if(!this.shellApi.checkEvent("set_night") && !this.shellApi.checkEvent("set_evening"))
         {
            super._hitContainer["sundae_mc"].visible = false;
            super._hitContainer["icecream_mc"].visible = false;
         }
         if(!this.shellApi.checkEvent("set_night"))
         {
            super._hitContainer["sign_night_mc"].visible = false;
            super._hitContainer["apoth_night_mc"].visible = false;
            super._hitContainer["eyes1_mc"].visible = false;
            super._hitContainer["eyes2_mc"].visible = false;
         }
         else
         {
            super._hitContainer["sign_mc"].visible = false;
            super._hitContainer["apoth_mc"].visible = false;
            ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).apoth_btn,this,handleApothButtonClicked,null,null,"click");
         }
         if(this.shellApi.checkEvent("set_morning") || this.shellApi.checkEvent("set_evening") || this.shellApi.checkEvent("set_night"))
         {
            super.removeEntity(_woman);
            super.removeEntity(_man);
            super.removeEntity(_father);
            super.removeEntity(_junior);
            super.removeEntity(_edgar);
         }
         else if(!this.shellApi.checkEvent("spoke_edgar_carnival"))
         {
            _edgarSpeakZoneEntity = super.getEntityById("edgarSpeakZone");
            edgarSpeakZone = _edgarSpeakZoneEntity.get(Zone);
            edgarSpeakZone.pointHit = true;
            edgarSpeakZone.entered.addOnce(doEdgarSpeak);
            (this._doormidway.get(Display) as Display).visible = false;
            (this._doormidway.get(Sleep) as Sleep).sleeping = true;
         }
         else
         {
            super.removeEntity(_edgar);
         }
         checkReplay();
         if(!shellApi.profileManager.active.isMember && !shellApi.checkEvent("started_ea_demo"))
         {
            shellApi.completeEvent("started_ea_demo");
            shellApi.track("Demo","StartDemo",null,gCampaignName);
         }
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var newspaperPop:NewspaperPopup = null;
         var _loc6_:String = event;
         if("showPaperPop" === _loc6_)
         {
            newspaperPop = super.addChildGroup(new NewspaperPopup(super.overlayContainer)) as NewspaperPopup;
         }
      }
      
      private function doEdgarSpeak(... args) : void
      {
         lockControl();
         var actChain:ActionChain = new ActionChain(this);
         actChain.lockInput = true;
         actChain.addAction(new TalkAction(player,"whoAreYou"));
         actChain.addAction(new TalkAction(_edgar,"imEdgar"));
         actChain.addAction(new TalkAction(player,"youNervous"));
         actChain.addAction(new TalkAction(_edgar,"waitingCarnival"));
         actChain.addAction(new TalkAction(player,"howHelp"));
         actChain.addAction(new TalkAction(_edgar,"bigHelp"));
         actChain.addAction(new MoveAction(_edgar,new Point(4900,1280)));
         actChain.execute(this.finishEdgarSpeak);
      }
      
      private function finishEdgarSpeak(... args) : void
      {
         super.removeEntity(_edgar);
         super.shellApi.triggerEvent("spoke_edgar_carnival",true);
         restoreControl();
         (this._doormidway.get(Display) as Display).visible = true;
         (this._doormidway.get(Sleep) as Sleep).sleeping = false;
      }
      
      private function handleApothButtonClicked(entity:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("needInApothecary");
      }
      
      private function checkReplay() : void
      {
         var lookAspectData:LookAspectData = null;
         var lookData:LookData = null;
         if(!shellApi.checkEvent("gotItem_" + "flashlight"))
         {
            lookAspectData = SkinUtils.getLookAspect(player,"item");
            if(lookAspectData)
            {
               lookData = new LookData();
               lookData.applyAspect(lookAspectData);
               if(lookAspectData.value == "mc_flashlight_normal")
               {
                  SkinUtils.removeLook(player,lookData);
               }
            }
         }
         if(!shellApi.checkEvent("gotItem_" + "flashlight_black"))
         {
            lookAspectData = SkinUtils.getLookAspect(player,"item");
            if(lookAspectData)
            {
               lookData = new LookData();
               lookData.applyAspect(lookAspectData);
               if(lookAspectData.value == "mc_flashlight_black")
               {
                  SkinUtils.removeLook(player,lookData);
               }
            }
         }
         if(!shellApi.checkEvent("gotItem_" + "hammer"))
         {
            lookAspectData = SkinUtils.getLookAspect(player,"item");
            if(lookAspectData)
            {
               lookData = new LookData();
               lookData.applyAspect(lookAspectData);
               if(lookAspectData.value == "mc_hammer")
               {
                  SkinUtils.removeLook(player,lookData);
               }
            }
         }
         if(!shellApi.checkEvent("gotItem_" + "fly_mask"))
         {
            lookAspectData = SkinUtils.getLookAspect(player,"facial");
            if(lookAspectData)
            {
               lookData = new LookData();
               lookData.applyAspect(lookAspectData);
               if(lookAspectData.value == "mc_fly_mask")
               {
                  SkinUtils.removeLook(player,lookData);
               }
            }
         }
      }
      
      private function lockControl() : void
      {
         MotionUtils.zeroMotion(super.player,"x");
         CharUtils.lockControls(super.player,true,true);
         SceneUtil.lockInput(this,true);
      }
      
      private function restoreControl() : void
      {
         CharUtils.lockControls(super.player,false,false);
         MotionUtils.zeroMotion(super.player);
         SceneUtil.lockInput(this,false);
      }
   }
}

