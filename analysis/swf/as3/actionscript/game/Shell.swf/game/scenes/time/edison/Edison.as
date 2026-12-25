package game.scenes.time.edison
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
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.edison.components.MovingCar;
   import game.scenes.time.edison.systems.MovingCarSystem;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Smoke;
   import game.util.EntityUtils;
   
   public class Edison extends PlatformerGameScene
   {
      
      private static var STOP_X:Number = 1900;
      
      private static var ACCEL:Number = 100;
      
      private static var MAX_VELOCITY:Point = new Point(200,0);
      
      private var car:Entity;
      
      private var movingAudio:Audio;
      
      private var timeButton:Entity;
      
      private var _events:TimeEvents;
      
      private var movingCar:MovingCar;
      
      private var motor:MovieClip;
      
      private var emitter:Smoke;
      
      private var movingCarSystem:MovingCarSystem;
      
      public function Edison()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/edison/";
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
         movingCarSystem = new MovingCarSystem();
         movingCarSystem._reachedEnd.addOnce(handleStopCar);
         super.addSystem(movingCarSystem,2);
         placeTimeDeviceButton();
         setupMovingCar();
         _events = TimeEvents(events);
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function setupMovingCar() : void
      {
         motor = this._hitContainer["benz"]["carBench"]["motor"];
         motor.gotoAndStop(1);
         var motorBtn:MovieClip = this._hitContainer["motorBtn"];
         var motorBtnEntity:Entity = ButtonCreator.createButtonEntity(motorBtn,this,moveCar,null,null,"click",true,true);
         ToolTipCreator.addToEntity(motorBtnEntity);
         var benz:MovieClip = this._hitContainer["benz"];
         car = EntityUtils.createMovingEntity(this,benz);
         var carMotion:Motion = new Motion();
         carMotion.minVelocity = new Point(0,0);
         carMotion.maxVelocity = MAX_VELOCITY;
         car.add(carMotion);
         var wheel1:MovieClip = this._hitContainer["benz"]["bigWheel"];
         var bigWheel:Entity = EntityUtils.createMovingEntity(this,wheel1);
         bigWheel.add(new Motion());
         var wheel2:MovieClip = this._hitContainer["benz"]["smallWheel"];
         var smallWheel:Entity = EntityUtils.createMovingEntity(this,wheel2);
         smallWheel.add(new Motion());
         var seat:Entity = super.getEntityById("carSeat");
         var follow:FollowTarget = new FollowTarget();
         follow.target = car.get(Spatial);
         follow.offset = new Point(seat.get(Spatial).x - car.get(Spatial).x,seat.get(Spatial).y - car.get(Spatial).y);
         seat.add(follow);
         var top:Entity = super.getEntityById("carTop");
         var target:FollowTarget = new FollowTarget();
         target.target = car.get(Spatial);
         target.offset = new Point(top.get(Spatial).x - car.get(Spatial).x,top.get(Spatial).y - car.get(Spatial).y);
         top.add(target);
         movingCar = new MovingCar();
         movingCar.bigWheel = bigWheel;
         movingCar.smallWheel = smallWheel;
         movingCar.seatPlatform = seat;
         movingCar.topPlatform = top;
         movingCar.stopX = STOP_X;
         movingCar.accel = ACCEL;
         movingCar.state = "stopped";
         car.add(movingCar);
      }
      
      private function handleStopCar() : void
      {
         movingAudio.stopAll("effects");
         movingAudio.play("effects/tractor_stop_01.mp3",false,["position","fade"]);
         motor.gotoAndStop(1);
         emitter.counter.stop();
      }
      
      private function moveCar(entity:Entity) : void
      {
         ToolTipCreator.removeFromEntity(entity);
         super.removeEntity(entity);
         motor.play();
         movingCar.state = "moving";
         var motorEntity:Entity = EntityUtils.createSpatialEntity(this,motor);
         var followTarget:Spatial = motorEntity.get(Spatial);
         movingAudio = new Audio();
         var soundEntity:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["audioHolder"]);
         soundEntity.add(movingAudio);
         soundEntity.add(new AudioRange(1500,0,1,Sine.easeIn));
         movingAudio.play("effects/tractor_start_01.mp3",false,["position","fade"]);
         movingAudio.play("effects/tractor_01_L.mp3",true,["position","fade"]);
         soundEntity.add(new FollowTarget(car.get(Spatial),1));
         emitter = new Smoke();
         emitter.init(followTarget);
         var group:Group = OwningGroup(motorEntity.get(OwningGroup)).group;
         var container:DisplayObjectContainer = Display(motorEntity.get(Display)).container;
         var emitterEntity:Entity = EmitterCreator.create(group,container,emitter,-45,15,motorEntity,"smoke",followTarget);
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

