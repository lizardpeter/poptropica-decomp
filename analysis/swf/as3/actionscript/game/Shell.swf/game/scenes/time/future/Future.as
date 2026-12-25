package game.scenes.time.future
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Mover;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.motion.Threshold;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.scene.hit.MovingHitData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.future.components.HitElevator;
   import game.scenes.time.future.systems.HitElevatorSystem;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Wind;
   import game.systems.motion.ThresholdSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   
   public class Future extends PlatformerGameScene
   {
      
      private static var LIFT_VELOCITY:Number = 300;
      
      private var train1Audio:Audio;
      
      private var liftAudio:Audio;
      
      private var timeButton:Entity;
      
      public var _events:TimeEvents;
      
      private var lastEvent:String = "null";
      
      public function Future()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/future/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         super.loaded();
         _events = TimeEvents(events);
         placeTimeDeviceButton();
         this.addSystem(new ThresholdSystem(),2);
         this.addSystem(new HitElevatorSystem(),10);
         var char1Dialog:Dialog = this.getEntityById("char1").get(Dialog);
         char1Dialog.current.dialog = String(char1Dialog.current.dialog).replace("[PlayerName]",this.shellApi.profileManager.active.avatarName.toString());
         setupTrains();
         setupFans();
         setupElevator();
         setupTubeZone();
         shellApi.eventTriggered.add(handleEventTriggered);
         if(shellApi.checkEvent("teleport"))
         {
            _transportGroup = this.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "lift_activated" && lastEvent != event)
         {
            liftAudio.play("effects/hover_lift_01_L.mp3",true,["position","fade"]);
         }
         if(event == "lift_deactivated" && lastEvent != event)
         {
            liftAudio.stopAll("effects");
         }
         lastEvent = event;
      }
      
      private function setupTrains() : void
      {
         var i:int = 0;
         var trainDisplay:Entity = null;
         var display:MovieClip = null;
         var trainAir:MovieClip = null;
         var trainAirShute:Entity = null;
         var mover:Mover = null;
         var follow:FollowTarget = null;
         var engineAudio:Audio = null;
         var engineEntity:Entity = null;
         var bottom:Entity = null;
         var top:Entity = null;
         var train2Audio:Audio = null;
         var numTrains:int = 2;
         for(i = 1; i <= numTrains; )
         {
            trainDisplay = this.getEntityById("train" + i);
            display = EntityUtils.getDisplayObject(trainDisplay) as MovieClip;
            this._hitContainer.setChildIndex(display,this._hitContainer.numChildren - 1);
            trainAir = this._hitContainer["airShute" + i];
            trainAirShute = EntityUtils.createSpatialEntity(this,trainAir);
            mover = new Mover();
            mover.acceleration = new Point(0,-1300);
            mover.friction = new Point(400,0);
            mover.stickToPlatforms = false;
            trainAirShute.add(mover);
            follow = new FollowTarget(trainDisplay.get(Spatial));
            follow.offset = new Point(0,-50);
            trainAirShute.add(follow);
            Display(trainDisplay.get(Display)).displayObject = DisplayUtils.convertToBitmapSprite(display).sprite;
            if(PerformanceUtils.qualityLevel > 60)
            {
               windParticle(new Rectangle(-trainAir.width / 2,0,trainAir.width,trainAir.height),trainAirShute);
            }
            engineAudio = new Audio();
            engineEntity = EntityUtils.createSpatialEntity(this,_hitContainer["trainAirAudioHolder" + i]);
            engineEntity.add(engineAudio);
            engineEntity.add(new AudioRange(1400,0,1,Sine.easeIn));
            engineAudio.play("effects/turbine_engine_01_loop.mp3",true,["position","fade"]);
            engineEntity.add(new FollowTarget(trainDisplay.get(Spatial),1));
            if(i == 1)
            {
               bottom = super.getEntityById("train1BottomPlatform");
               top = super.getEntityById("train1TopPlatform");
               bottom.remove(MovingHitData);
               top.remove(MovingHitData);
               train1Audio = new Audio();
               engineEntity.add(train1Audio);
               train1Audio.play("effects/mono_rail_01_L.mp3",true,["position","fade"]);
               trainMove(bottom,top,2,0,false);
            }
            else
            {
               train2Audio = new Audio();
               engineEntity.add(train2Audio);
               train2Audio.play("effects/mono_rail_01_L.mp3",true,["position","fade"]);
            }
            i++;
         }
      }
      
      private function trainMove(bottom:Entity, top:Entity, waitTime:Number, state:uint = 0, wait:Boolean = false) : void
      {
         var bottomMotion:Motion = bottom.get(Motion);
         var topMotion:Motion = top.get(Motion);
         var threshold:Threshold = new Threshold("x");
         if(wait)
         {
            bottomMotion.velocity = new Point(0,0);
            topMotion.velocity = new Point(0,0);
            SceneUtil.addTimedEvent(this,new TimedEvent(waitTime,1,Command.create(trainMove,bottom,top,waitTime,state,false)));
            train1Audio.stop("effects/mono_rail_01_L.mp3");
            train1Audio.play("effects/mono_rail_stop_01.mp3",false,["position","fade"]);
         }
         else
         {
            if(state == 0)
            {
               bottomMotion.velocity.x = 150;
               topMotion.velocity.x = 150;
               threshold.operator = ">";
               threshold.threshold = 3184;
               threshold.entered.addOnce(Command.create(trainMove,bottom,top,waitTime,1,true));
               train1Audio.play("effects/mono_rail_01_L.mp3",true,["position","fade"]);
            }
            else if(state == 1)
            {
               bottomMotion.velocity.x = -150;
               topMotion.velocity.x = -150;
               threshold.operator = "<";
               threshold.threshold = 1967;
               threshold.entered.addOnce(Command.create(trainMove,bottom,top,waitTime,0,true));
               train1Audio.play("effects/mono_rail_01_L.mp3",true,["position","fade"]);
            }
            bottom.add(threshold);
         }
      }
      
      private function windParticle(ventBounds:Rectangle, vent:Entity) : void
      {
         var wind:Wind = new Wind();
         wind.init(18,ventBounds);
         var group:Group = OwningGroup(vent.get(OwningGroup)).group;
         var container:DisplayObjectContainer = Display(vent.get(Display)).displayObject;
         var emitterEntity:Entity = EmitterCreator.create(group,container,wind);
      }
      
      private function setupFans() : void
      {
         var i:int = 0;
         var fan:Sprite = null;
         var fanEntity:Entity = null;
         var fanMotion:Motion = null;
         var fanAudio:Audio = null;
         var fanSoundEntity:Entity = null;
         var numFans:Number = 2;
         for(i = 1; i <= numFans; )
         {
            fan = DisplayUtils.convertToBitmapSprite(this._hitContainer["fan" + i]).sprite;
            fanEntity = EntityUtils.createMovingEntity(this,fan);
            fanEntity.add(new Sleep(true));
            fanMotion = fanEntity.get(Motion);
            fanMotion.rotationVelocity = 300;
            fanAudio = new Audio();
            fanSoundEntity = EntityUtils.createSpatialEntity(this,_hitContainer["fanAudioHolder" + i]);
            fanSoundEntity.add(fanAudio);
            fanSoundEntity.add(new AudioRange(1200,0,1,Sine.easeIn));
            fanAudio.play("effects/spinning_fans_01_L.mp3",true,["position","fade"]);
            i++;
         }
      }
      
      private function setupElevator() : void
      {
         var lift:Entity = super.getEntityById("lift");
         var liftDisplay:MovieClip = EntityUtils.getDisplayObject(lift) as MovieClip;
         this._hitContainer.setChildIndex(liftDisplay,this._hitContainer.numChildren - 1);
         Display(lift.get(Display)).displayObject = DisplayUtils.convertToBitmapSprite(liftDisplay).sprite;
         var elevator:Entity = super.getEntityById("elevator");
         var hitElevator:HitElevator = new HitElevator();
         hitElevator.endPoints = new Point(460,1935);
         hitElevator.velocity = LIFT_VELOCITY;
         elevator.add(hitElevator);
         liftAudio = new Audio();
         var soundEntity:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["elevatorAudioHolder"]);
         soundEntity.add(liftAudio);
         soundEntity.add(new AudioRange(1200,0,1,Sine.easeIn));
         soundEntity.add(new FollowTarget(elevator.get(Spatial),1));
      }
      
      private function setupTubeZone() : void
      {
         var hit:Entity = super.getEntityById("zone1");
         var zone:Zone = hit.get(Zone);
         zone.pointHit = true;
         zone.entered.add(tubeTriggered);
      }
      
      private function tubeTriggered(zoneId:String, characterId:String) : void
      {
         super.shellApi.triggerEvent("entered_tube");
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

