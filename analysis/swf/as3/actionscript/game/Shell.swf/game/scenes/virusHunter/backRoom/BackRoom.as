package game.scenes.virusHunter.backRoom
{
   import ash.core.Entity;
   import com.greensock.TimelineMax;
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.components.hit.Zone;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.KeyboardTyping;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.backRoom.particles.ShrinkParticles;
   import game.scenes.virusHunter.bloodStream.BloodStream;
   import game.scenes.virusHunter.joesCondo.JoesCondo;
   import game.scenes.virusHunter.shipTutorial.ShipTutorial;
   import game.ui.popup.Popup;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   
   public class BackRoom extends PlatformerGameScene
   {
      
      private var _reachedPad:Boolean = false;
      
      private var _lange:Entity;
      
      private var _timer:Timer;
      
      private var _padReady:Boolean = false;
      
      private var _inZone:Boolean = false;
      
      private var _bg:DisplayObject;
      
      private var _hl:DisplayObject;
      
      private var _fg:DisplayObject;
      
      private var _particleEmitter:ShrinkParticles;
      
      private var _shrinkRayBMC:Object;
      
      private var _timeLine:TimelineMax;
      
      private var isMember:Boolean;
      
      public function BackRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/backRoom/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var interaction:Interaction = null;
         var zoneHitEntity:Entity = null;
         var zoneHit:Zone = null;
         var startInt:Interaction = null;
         super.loaded();
         isMember = super.shellApi.profileManager.active.isMember;
         _lange = super.getEntityById("npc");
         var shrinkRay:MovieClip = super._hitContainer["shrinkRay"];
         _shrinkRayBMC = convertToBMC(shrinkRay);
         super._hitContainer["laserBeam"].visible = false;
         super._hitContainer["laserEffect"].visible = false;
         var bg:Entity = super.getEntityById("background");
         _bg = Display(bg.get(Display)).displayObject;
         _hl = super._hitContainer;
         var fg:Entity = super.getEntityById("foreground");
         _fg = Display(fg.get(Display)).displayObject;
         var virusEvents:VirusHunterEvents = new VirusHunterEvents();
         if(super.shellApi.checkEvent("entered_joe"))
         {
            super.removeEntity(_lange);
            if(!super.shellApi.checkHasItem("medalVirusHunter"))
            {
               super.shellApi.loadScene(BloodStream,0,0);
            }
         }
         else if(super.shellApi.checkEvent("completed_tutorial"))
         {
            SceneUtil.lockInput(this,true);
            interaction = _lange.get(Interaction);
            interaction.click.dispatch(_lange);
         }
         else
         {
            initParticles();
            zoneHitEntity = super.getEntityById("zoneHit");
            zoneHit = zoneHitEntity.get(Zone);
            zoneHit.entered.add(handleZoneEntered);
            zoneHit.exitted.add(handleZoneExitted);
            zoneHit.inside.add(handleZoneInside);
            zoneHit.shapeHit = false;
            zoneHit.pointHit = true;
            startInt = _lange.get(Interaction);
            startInt.click.add(startConversation);
         }
         super.shellApi.eventTriggered.add(handleEventTriggered);
      }
      
      private function handleZoneEntered(zoneId:String, characterId:String) : void
      {
         if(_padReady)
         {
            _inZone = true;
            SceneUtil.lockInput(this,true);
            CharUtils.lockControls(super.player);
            CharUtils.moveToTarget(super.player,217,736,true,reachedTarget);
         }
      }
      
      private function handleZoneExitted(zoneId:String, characterId:String) : void
      {
         _inZone = false;
      }
      
      private function handleZoneInside(zoneId:String, characterId:String) : void
      {
      }
      
      private function reachedTarget($entity:Entity) : void
      {
         if(_reachedPad == false)
         {
            CharUtils.setDirection(super.player,true);
            _timer = new Timer(2000,1);
            _timer.addEventListener("timerComplete",startSequence);
            _timer.start();
            _reachedPad = true;
         }
      }
      
      private function startSequence($event:TimerEvent) : void
      {
         trace("START SEQUENCE " + _timer);
         _timer.removeEventListener("timerComplete",startSequence);
         _timer.stop();
         _timer = null;
         SceneUtil.setCameraTarget(this,_lange);
         redAlert();
         super.shellApi.triggerEvent("startSequence");
         CharUtils.setAnim(_lange,KeyboardTyping,false);
      }
      
      private function convertToBMC(mc:MovieClip) : Object
      {
         var mcBMPD:BitmapData = new BitmapData(mc.width,mc.height,true,0);
         var mcBMP:Bitmap = new Bitmap(mcBMPD,"auto",false);
         mcBMPD.draw(mc);
         mc.visible = false;
         mcBMP.x = mc.x;
         mcBMP.y = mc.y;
         mc.parent.addChild(mcBMP);
         mc.parent.swapChildren(mc,mcBMP);
         return {
            "bitmap":mcBMP,
            "mc":mc
         };
      }
      
      private function toggleBMC($object:Object) : void
      {
         $object.mc.parent.swapChildren($object.bitmap,$object.mc);
         $object.bitmap.visible = false;
         $object.mc.visible = true;
      }
      
      private function showPopup() : void
      {
         var handleBPFound:* = function():void
         {
            popup.removed.addOnce(foundBP);
         };
         var popup:BlueprintPopup = super.addChildGroup(new BlueprintPopup(super.overlayContainer)) as BlueprintPopup;
         popup.id = "blueprintPopup";
         popup.bpFound.addOnce(handleBPFound);
      }
      
      private function foundBP(popup:BlueprintPopup) : void
      {
         super.shellApi.triggerEvent("foundBP");
      }
      
      private function redAlert() : void
      {
         if(_timeLine)
         {
            _timeLine.clear();
         }
         else
         {
            _timeLine = new TimelineMax({
               "repeat":-1,
               "repeatDelay":0.5
            });
         }
         _timeLine.appendMultiple(TweenMax.allTo([_bg,_hl,_fg],1,{"colorMatrixFilter":{
            "colorize":16711680,
            "amount":0.8
         }},0.1));
         _timeLine.appendMultiple(TweenMax.allTo([_bg,_hl,_fg],1,{"colorMatrixFilter":{}},0.1));
      }
      
      private function prepFire() : void
      {
         _timeLine.clear();
         _timeLine = new TimelineMax();
         _timeLine.appendMultiple(TweenMax.allTo([_bg],9,{"colorMatrixFilter":{
            "colorize":3342591,
            "amount":0.7
         }},0.1));
         _timeLine.insertMultiple(TweenMax.allTo([_hl,_fg],9,{"colorMatrixFilter":{
            "colorize":3394815,
            "amount":0.3
         }},0.1));
      }
      
      private function fire($event:TimerEvent) : void
      {
         _shrinkRayBMC = convertToBMC(_shrinkRayBMC.mc);
         super._hitContainer.swapChildren(super._hitContainer["laserEffect"],Display(super.player.get(Display)).displayObject);
         _timer.removeEventListener("timerComplete",fire);
         super._hitContainer["laserBeam"].visible = true;
         super._hitContainer["laserEffect"].visible = true;
         _particleEmitter.startGas();
         _timeLine.clear();
         _timeLine = new TimelineMax({
            "repeat":-1,
            "yoyo":true
         });
         TweenMax.to(_fg,0.5,{"colorMatrixFilter":{
            "colorize":3342336,
            "amount":0.8
         }});
         _timeLine.appendMultiple(TweenMax.allTo([_bg,_hl],0.025,{"colorMatrixFilter":{
            "colorize":3342591,
            "contrast":3,
            "amount":1
         }},0.012));
         _timeLine.appendMultiple(TweenMax.allTo([_bg,_hl],0.025,{"colorMatrixFilter":{
            "colorize":3407871,
            "amount":1
         }},0.012));
         super.shellApi.triggerEvent("beamFired");
      }
      
      private function initParticles() : void
      {
         var group:Group = this;
         var container:DisplayObjectContainer = super._hitContainer;
         _particleEmitter = new ShrinkParticles();
         _particleEmitter.init();
         var basicEmitter:Entity = EmitterCreator.create(group,container,_particleEmitter,236,846);
      }
      
      private function finishShrink() : void
      {
         _particleEmitter.stopGas();
         _timeLine.clear();
         _timeLine = new TimelineMax();
         _timeLine.appendMultiple(TweenMax.allTo([_bg,_hl],2,{"colorMatrixFilter":{}}));
         _timeLine.appendMultiple(TweenMax.allTo([_bg,_hl,_fg],3,{
            "colorMatrixFilter":{
               "colorize":0,
               "amount":1
            },
            "onComplete":startShipTutorial
         }));
      }
      
      private function startShipTutorial() : void
      {
         super.shellApi.loadScene(ShipTutorial,1000,500);
      }
      
      private function startConversation(entity:Entity) : void
      {
         SceneUtil.lockInput(this,true);
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var playerHeight:Number = NaN;
         var downMove:Number = NaN;
         var sceneSoundEntity:Entity = null;
         var sceneAudio:Audio = null;
         switch(event)
         {
            case "showPopup":
               showPopup();
               break;
            case "padReady":
               SceneUtil.lockInput(this,false);
               _padReady = true;
               break;
            case "startSequence2":
               SceneUtil.setCameraTarget(this,super.player);
               break;
            case "startSequence3":
               SceneUtil.setCameraTarget(this,_lange);
               break;
            case "startSequence4":
               toggleBMC(_shrinkRayBMC);
               _shrinkRayBMC.mc.device.play();
               break;
            case "startSequence5":
               prepFire();
               SceneUtil.setCameraTarget(this,super.player);
               break;
            case "startSequence6":
               SceneUtil.setCameraTarget(this,_lange);
               break;
            case "startSequence7":
               SceneUtil.setCameraTarget(this,super.player);
               _timer = new Timer(1000,1);
               _timer.addEventListener("timerComplete",fire);
               _timer.start();
               break;
            case "beamFired2":
               playerHeight = Number(Spatial(super.player.get(Spatial)).height);
               downMove = playerHeight + Spatial(super.player.get(Spatial)).y;
               TweenLite.to(Spatial(super.player.get(Spatial)),3,{"scale":0.01});
               break;
            case "beamFired4":
               finishShrink();
               super._hitContainer["laserBeam"].visible = false;
               super._hitContainer["laserEffect"].visible = false;
               sceneSoundEntity = super.getEntityById("sceneSound");
               sceneAudio = sceneSoundEntity.get(Audio);
               sceneAudio.stop("weapon_laser_blade_hum_1_L.mp3");
               break;
            case "loadJoesCondo":
               super.shellApi.loadScene(JoesCondo,0,0);
         }
      }
      
      private function reloadScene(popup:Popup = null) : void
      {
         super.shellApi.loadScene(BackRoom);
      }
   }
}

