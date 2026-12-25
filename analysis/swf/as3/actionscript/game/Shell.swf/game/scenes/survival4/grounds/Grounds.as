package game.scenes.survival4.grounds
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.creators.CameraLayerCreator;
   import engine.creators.InteractionCreator;
   import engine.data.AudioWrapper;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Children;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.Platform;
   import game.components.hit.Zone;
   import game.components.render.Light;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.render.LightCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Drink;
   import game.data.animation.entity.character.Proud;
   import game.data.comm.PopResponse;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.survival4.Survival4Events;
   import game.systems.render.LightSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.ui.popup.IslandEndingPopup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class Grounds extends PlatformerGameScene
   {
      
      private var _events:Survival4Events;
      
      private var _gogglesOn:Boolean = false;
      
      private var _lantern:Entity;
      
      private var _dog:Entity;
      
      private var _dogLight:Entity;
      
      private var _dogZone:Entity;
      
      private var _platforms:Entity;
      
      private var _gate:Entity;
      
      public function Grounds()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival4/grounds/";
         super.init(container);
         var cameraLayerCreator:CameraLayerCreator = new CameraLayerCreator();
         var lightLayerDisplay:Sprite = new Sprite();
         lightLayerDisplay.name = "lightLayer";
         this.addEntity(cameraLayerCreator.create(lightLayerDisplay,0,"lightLayer"));
         this.groupContainer.addChild(lightLayerDisplay);
         lightLayerDisplay.mouseChildren = false;
         lightLayerDisplay.mouseEnabled = false;
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = super.events as Survival4Events;
         shellApi.eventTriggered.add(handleEventTrigger);
         _gate = EntityUtils.createSpatialEntity(this,_hitContainer["gate"]);
         setupDogZone();
         if(!shellApi.checkHasItem("medal_survival4"))
         {
            addLightOverlay();
            if(SkinUtils.getSkinPart(player,"facial").value == "survival_nightvision")
            {
               switchLights(true);
            }
            else
            {
               switchLights(false);
               player.get(Dialog).sayById("dark");
            }
         }
         DisplayUtils.moveToTop(_hitContainer["frontGate"]);
      }
      
      private function handleEventTrigger(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var playerSpatial:Spatial = null;
         var butler:Entity = null;
         if(event == "night_vision_off")
         {
            switchLights(false);
            if(shellApi.checkEvent("dog_ate_meat"))
            {
               gateClick(false);
            }
         }
         else if(event == "night_vision_on")
         {
            switchLights(true);
            if(shellApi.checkEvent("dog_ate_meat"))
            {
               gateClick();
            }
         }
         else if(event == "use_tainted_meat")
         {
            playerSpatial = this.player.get(Spatial);
            if(playerSpatial.x > 1260 && playerSpatial.x < 1550 && playerSpatial.y < 525)
            {
               SceneUtil.lockInput(this,true);
               CharUtils.moveToTarget(this.player,1320,450,true,dropMeat,new Point(20,100)).validCharStates = new <String>["stand"];
            }
            else
            {
               player.get(Dialog).sayById("no_use");
            }
         }
         else if(event == "use_armory_key" || event == "use_empty_pitcher" || event == "use_full_pitcher" || event == "use_spear" || event == "use_trophy_room_key")
         {
            player.get(Dialog).sayById("no_use");
         }
         else if(event == "play_horn")
         {
            butler = getEntityById("butler");
            CharUtils.setAnim(butler,Drink);
            CharUtils.getTimeline(butler).handleLabel("ending",hornBlown);
         }
      }
      
      private function hornBlown() : void
      {
         CharUtils.setDirection(player,false);
         CharUtils.moveToTarget(player,50,920,true,showVictoryPopup,new Point(25,100));
      }
      
      private function dropMeat(entity:Entity) : void
      {
         var meat:Entity = EntityUtils.createMovingEntity(this,_hitContainer["meat"]);
         var spatial:Spatial = meat.get(Spatial);
         spatial.x = 1255;
         spatial.y = 455;
         SceneUtil.setCameraTarget(this,meat,true);
         TweenUtils.globalTo(this,spatial,1,{
            "x":1200,
            "y":910,
            "ease":Quad.easeIn,
            "onComplete":Command.create(meatLanded,meat)
         });
      }
      
      private function meatLanded(meat:Entity) : void
      {
         AudioUtils.play(this,"effects/flesh_impact_04.mp3");
         var timeline:Timeline = _dog.get(Timeline);
         timeline.gotoAndPlay("eat");
         timeline.handleLabel("chomp",Command.create(AudioUtils.play,this,"effects/chomp_01.mp3"));
         timeline.handleLabel("chompEnd",Command.create(SceneUtil.addTimedEvent,this,new TimedEvent(2,1,makeDogSleep)));
         this.removeEntity(meat);
      }
      
      private function makeDogSleep() : void
      {
         var timeline:Timeline = _dog.get(Timeline);
         timeline.gotoAndPlay("sleep");
         timeline.handleLabel("end",dogDoneEating);
      }
      
      private function dogDoneEating() : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player,true);
         shellApi.removeItem("taintedMeat");
         shellApi.completeEvent("dog_ate_meat");
         prepareForEnding();
      }
      
      private function playRandomSnore() : void
      {
         var audioWrapper:AudioWrapper = Audio(_dog.get(Audio)).play("effects/large_animal_snore_0" + (int(Math.random() * 3 + 1)) + ".mp3",false,["position","fade"]);
         audioWrapper.complete.addOnce(playRandomSnore);
      }
      
      private function prepareForEnding() : void
      {
         _dogZone.get(Zone).entered.removeAll();
         removeEntity(_dogZone,true);
         _dog.add(new Audio());
         _dog.add(new AudioRange(900,0,1,Sine.easeIn));
         playRandomSnore();
         EntityUtils.turnOffSleep(getEntityById("buren"));
         EntityUtils.turnOffSleep(getEntityById("butler"));
         if(!shellApi.checkHasItem("medal_survival4"))
         {
            if(SkinUtils.getSkinPart(player,"facial").value == "survival_nightvision")
            {
               gateClick();
            }
         }
      }
      
      private function showEnding(clicker:Entity, gate:Entity) : void
      {
         SceneUtil.lockInput(this,true);
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("free");
         dialog.complete.addOnce(giveMedal);
      }
      
      private function giveMedal(dialogData:DialogData) : void
      {
         var itemGroup:ItemGroup = this.getGroupById("itemGroup") as ItemGroup;
         itemGroup.showAndGetItem("medal_survival4",null,beProud);
      }
      
      private function beProud() : void
      {
         CharUtils.setAnim(player,Proud);
         CharUtils.getTimeline(player).handleLabel("ending",floodLights);
      }
      
      private function floodLights() : void
      {
         this.removeSystemByClass(LightSystem);
         player.remove(Light);
         _dog.remove(Light);
         _lantern.remove(Light);
         removeEntity(getEntityById("lightOverlay"));
         var lightLayerDisplay:DisplayObjectContainer = this.getEntityById("lightLayer").get(Display).displayObject;
         var lightCreator:LightCreator = new LightCreator();
         lightCreator.setupLight(this,lightLayerDisplay,0.4,false,16711680);
         getEntityById("lightOverlay").get(Display).alpha = 0;
         var buren:Entity = getEntityById("buren");
         var butler:Entity = getEntityById("butler");
         var burenSpatial:Spatial = buren.get(Spatial);
         burenSpatial.x = 2100;
         burenSpatial.y = 870;
         var butlerSpatial:Spatial = butler.get(Spatial);
         butlerSpatial.x = 2200;
         butlerSpatial.y = 870;
         toRed(getEntityById("lightOverlay").get(Display));
         SceneUtil.setCameraPoint(this,2270,280);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(moveToBuren,buren,butler)));
      }
      
      private function moveToBuren(buren:Entity, butler:Entity) : void
      {
         AudioUtils.play(this,"music/caught.mp3");
         SceneUtil.setCameraTarget(this,buren);
         var playerSpatial:Spatial = player.get(Spatial);
         playerSpatial.x = 380;
         playerSpatial.y = 870;
         SkinUtils.emptySkinPart(player,"facial");
         var motionControl:CharacterMotionControl = new CharacterMotionControl();
         motionControl.maxVelocityX = 350;
         buren.add(motionControl);
         var butlerMotionControl:CharacterMotionControl = new CharacterMotionControl();
         butlerMotionControl.maxVelocityX = 300;
         butler.add(butlerMotionControl);
         CharUtils.moveToTarget(buren,500,870,true,burenAtPlayer);
         CharUtils.moveToTarget(butler,600,870,true);
      }
      
      private function toRed(display:Display) : void
      {
         AudioUtils.play(this,"effects/alarm_06.mp3",0.5);
         TweenUtils.globalTo(this,display,0.75,{
            "alpha":1,
            "onComplete":toWhite,
            "onCompleteParams":[display]
         });
      }
      
      private function toWhite(display:Display) : void
      {
         TweenUtils.globalTo(this,display,0.75,{
            "alpha":0,
            "onComplete":toRed,
            "onCompleteParams":[display]
         });
      }
      
      private function burenAtPlayer(buren:Entity) : void
      {
         CharUtils.setDirection(player,true);
         buren.get(Dialog).sayById("eager");
      }
      
      private function showVictoryPopup(entity:Entity) : void
      {
         shellApi.completedIsland("",onCompletions);
      }
      
      private function onCompletions(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false);
         this.addChildGroup(new IslandEndingPopup(this.overlayContainer));
      }
      
      private function addLightOverlay() : void
      {
         var lightCreator:LightCreator = new LightCreator();
         var lightLayerDisplay:DisplayObjectContainer = this.getEntityById("lightLayer").get(Display).displayObject;
         lightCreator.setupLight(this,lightLayerDisplay,0.97);
         this.groupContainer.setChildIndex(lightLayerDisplay,this.groupContainer.getChildIndex(getEntityById("uiLayer").get(Display).displayObject) - 1);
      }
      
      private function switchLights(goggles:Boolean) : void
      {
         _gogglesOn = goggles;
         if(goggles)
         {
            _lantern.remove(Light);
            _dog.remove(Light);
            _dogLight.remove(Light);
            player.add(new Light(500,0.97,0.5,true,3381555));
            _platforms.add(new Platform());
         }
         else
         {
            _platforms.remove(Platform);
            player.remove(Light);
            _dogLight.add(new Light(200,0.97,0.1,true,13824136));
            _lantern.add(new Light(325,0.97,0.6,true,13824136));
         }
      }
      
      private function gateClick(add:Boolean = true) : void
      {
         var sceneInteraction:SceneInteraction = null;
         if(add)
         {
            InteractionCreator.addToEntity(_gate,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.addOnce(showEnding);
            _gate.add(sceneInteraction);
            ToolTipCreator.addToEntity(_gate,"exitLeft");
         }
         else if(_gate.has(SceneInteraction))
         {
            _gate.get(SceneInteraction).reached.removeAll();
            EntityUtils.removeInteraction(_gate);
         }
      }
      
      private function setupDogZone() : void
      {
         _lantern = EntityUtils.createSpatialEntity(this,_hitContainer["lanternLight"],_hitContainer);
         _platforms = getEntityById("wood");
         _dogLight = EntityUtils.createSpatialEntity(this,_hitContainer["dogLight"],_hitContainer);
         _dogLight.add(new Light(200,0.95,0.1,true,13824136));
         _dogZone = getEntityById("zoneDog");
         Zone(_dogZone.get(Zone)).entered.addOnce(dogZoneEntered);
         this.convertContainer(_hitContainer["dog"]);
         _dog = TimelineUtils.convertAllClips(_hitContainer["dog"],null,this);
         var spatial:Spatial = new Spatial();
         EntityUtils.syncSpatial(spatial,_hitContainer["dog"]);
         _dog.add(spatial);
         if(shellApi.checkEvent("dog_ate_meat"))
         {
            _dog.get(Timeline).gotoAndPlay("sleep");
            prepareForEnding();
         }
         else
         {
            _dog.get(Timeline).gotoAndPlay("idle");
         }
      }
      
      private function dogZoneEntered(zoneId:String, charId:String) : void
      {
         SceneUtil.lockInput(this,true);
         SceneUtil.setCameraTarget(this,_dog);
         var dogChildren:Children = _dog.get(Children);
         var timeline:Timeline = dogChildren.children[0].get(Timeline);
         AudioUtils.play(this,"effects/bear_growl_01.mp3");
         timeline.gotoAndPlay("growl");
         timeline.handleLabel("end",dogAttacked);
      }
      
      private function dogAttacked() : void
      {
         AudioUtils.play(this,"music/caught.mp3");
         SceneUtil.lockInput(this,false);
         var dogPopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         dogPopup.updateText("The guard dog caught you! You\'ll need to distract him.","Try Again");
         dogPopup.configData("dogPopup.swf","scenes/survival4/shared/dogPopup/");
         dogPopup.popupRemoved.addOnce(dogPopupClosed);
         addChildGroup(dogPopup);
      }
      
      private function dogPopupClosed() : void
      {
         shellApi.loadScene(Grounds);
      }
   }
}

