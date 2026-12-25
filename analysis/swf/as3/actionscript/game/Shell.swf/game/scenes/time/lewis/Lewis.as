package game.scenes.time.lewis
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.hit.Platform;
   import game.components.hit.Zone;
   import game.components.input.Input;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stand;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Fire;
   import game.scenes.time.shared.emitters.FireSmoke;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Lewis extends PlatformerGameScene
   {
      
      private var beaver:Entity;
      
      private var beaverZone:Entity;
      
      private var hidingBeaver:Boolean = false;
      
      private var input:Input;
      
      private var tEvents:TimeEvents;
      
      private var _fire:Fire;
      
      private var _smoke:FireSmoke;
      
      private var timeButton:Entity;
      
      private var _returnedBool:Boolean = false;
      
      private var hidetimer:TimedEvent;
      
      public function Lewis()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/lewis/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         setupHidingBeaver();
         tEvents = TimeEvents(events);
         super.loaded();
         placeTimeDeviceButton();
         setupFire();
         var char:Entity = super.getEntityById("lewis");
         var charGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addFSM(char);
         super.shellApi.eventTriggered.add(handleEventTriggered);
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var char:Entity = null;
         if(event == "gotItem_" + "silverMedal")
         {
            if(!shellApi.checkHasItem("silverMedal") && !_returnedBool)
            {
               _returnedBool = true;
               shellApi.triggerEvent("item_returned_sound");
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               getEntityById("rope").remove(Platform);
               char = super.getEntityById("lewis");
               CharUtils.setAnim(char,Score);
               RigAnimation(CharUtils.getRigAnim(char)).ended.add(onCelebrateEnd);
            }
         }
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         var char2:Entity = super.getEntityById("lewis");
         CharUtils.setAnim(char2,Stand,false,0,0,true);
         getEntityById("rope").add(new Platform());
      }
      
      public function setupHidingBeaver() : void
      {
         var zone:Zone = null;
         if(!shellApi.checkEvent("gotItem_" + "stoneBowl"))
         {
            beaver = EntityUtils.createSpatialEntity(this,_hitContainer["beaverBowl"]);
            beaver = TimelineUtils.convertClip(super._hitContainer["beaverBowl"],this,beaver);
            ToolTipCreator.addToEntity(beaver);
            (beaver.get(Timeline) as Timeline).gotoAndStop("up");
            beaverZone = super.getEntityById("beaver_zone1");
            zone = beaverZone.get(Zone);
            zone.pointHit = true;
            zone.entered.addOnce(hitBeaver);
            input = shellApi.inputEntity.get(Input) as Input;
            input.inputDown.addOnce(delayedHide);
            input = SceneUtil.getInput(this);
            ToolTipCreator.addUIRollover(beaverZone,"click");
            beaverZone.add(new Sleep());
         }
         else
         {
            beaver = TimelineUtils.convertClip(super._hitContainer["beaverBowl"],this);
            (beaver.get(Timeline) as Timeline).gotoAndStop("hidden");
         }
      }
      
      private function delayedHide(input:Input) : void
      {
         hidetimer = SceneUtil.addTimedEvent(this,new TimedEvent(0.7,1,Command.create(hideBeaver,input)),"hidetimer");
      }
      
      private function hideBeaver(input:Input) : void
      {
         Timeline(beaver.get(Timeline)).gotoAndPlay("hide");
         Timeline(beaver.get(Timeline)).labelReached.add(showBeaver);
         setSleep(beaverZone,true);
         playBeaverSound();
      }
      
      private function removeBeaver() : void
      {
         input.inputDown.remove(delayedHide);
         if(hidetimer)
         {
            hidetimer.stop();
         }
         Timeline(beaver.get(Timeline)).labelReached.remove(showBeaver);
         (beaver.get(Timeline) as Timeline).gotoAndStop("hidden");
         setSleep(beaverZone,true);
         playBeaverSound();
      }
      
      private function showBeaver(label:String) : void
      {
         if(label == "hidden")
         {
            (beaver.get(Timeline) as Timeline).gotoAndPlay("appear");
            input.inputDown.addOnce(delayedHide);
            setSleep(beaverZone,false);
         }
      }
      
      private function playBeaverSound() : void
      {
         var audio:Audio = new Audio();
         audio.play("effects/pop_02.mp3",false,"position",5);
         beaver.add(audio);
         beaver.add(new AudioRange(1000,0.01,1,Quad.easeIn));
      }
      
      private function setSleep(entity:Entity, sleeping:Boolean = true) : void
      {
         var sleep:Sleep = entity.get(Sleep);
         if(sleep == null)
         {
            entity.add(new Sleep());
            sleep = entity.get(Sleep);
         }
         entity.get(Sleep).sleeping = sleeping;
         entity.get(Sleep).ignoreOffscreenSleep = sleeping;
      }
      
      private function hitBeaver(zoneId:String, characterId:String) : void
      {
         removeBeaver();
         shellApi.getItem("stoneBowl","time",true);
      }
      
      public function setupFire() : void
      {
         var name:String = "fireInteraction";
         _fire = new Fire();
         _fire.init(5,new RectangleZone(-13,-4,13,-4));
         EmitterCreator.create(this,this._hitContainer[name],_fire);
         _smoke = new FireSmoke();
         _smoke.init(9,new LineZone(new Point(-2,-20),new Point(2,-40)),new RectangleZone(-10,-5,10,-5));
         EmitterCreator.create(this,this._hitContainer[name],_smoke);
         var fireEnt:Entity = getEntityById(name);
         SceneInteraction(fireEnt.get(SceneInteraction)).reached.add(fireComment);
      }
      
      private function fireComment(entity:Entity, ent2:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("fireHot");
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

