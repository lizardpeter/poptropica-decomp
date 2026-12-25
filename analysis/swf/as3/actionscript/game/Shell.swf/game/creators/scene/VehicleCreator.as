package game.creators.scene
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.audio.HitAudio;
   import game.components.entity.Sleep;
   import game.components.entity.character.Player;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.CircularCollider;
   import game.components.entity.collider.RadialCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.SceneObjectCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.SceneObjectHit;
   import game.components.motion.AccelerateToTargetRotation;
   import game.components.motion.Edge;
   import game.components.motion.Mass;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.Navigation;
   import game.components.motion.TargetEntity;
   import game.components.scene.Vehicle;
   import game.data.vehicle.VehicleData;
   import game.scene.template.AudioGroup;
   
   public class VehicleCreator
   {
      
      private var _audioGroup:AudioGroup;
      
      public function VehicleCreator(param1:AudioGroup = null)
      {
         super();
         _audioGroup = param1;
      }
      
      public function createFromVehicleData(param1:DisplayObjectContainer, param2:Rectangle, param3:VehicleData) : Entity
      {
         return create(param1,param3.x,param3.y,param2,param3.target,param3.isPlayer,param3.id,param3.motion,param3.motionControlBase,param3.edge,param3.accelerateToTargetRotation,param3.vehicle,param3.addDynamicCollisions);
      }
      
      public function create(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:Rectangle, param5:Spatial = null, param6:Boolean = false, param7:String = null, param8:Motion = null, param9:MotionControlBase = null, param10:Edge = null, param11:AccelerateToTargetRotation = null, param12:Vehicle = null, param13:Boolean = true) : Entity
      {
         var _loc20_:Entity = new Entity();
         if(param7 != null)
         {
            _loc20_.add(new Id(param7));
         }
         if(param11 == null)
         {
            param11 = new AccelerateToTargetRotation();
            param11.rotationAcceleration = 250;
            param11.deadZone = 10;
         }
         _loc20_.add(param11);
         if(param10 == null)
         {
            param10 = new Edge(-20,-20,40,40);
         }
         _loc20_.add(param10);
         var _loc19_:Spatial = new Spatial(param2,param3);
         _loc20_.add(_loc19_);
         var _loc15_:Display = new Display(null,param1);
         _loc20_.add(_loc15_);
         if(param8 == null)
         {
            param8 = new Motion();
            param8.maxVelocity = new Point(150,150);
            param8.rotationFriction = 150;
            param8.rotationMaxVelocity = 150;
         }
         _loc20_.add(param8);
         var _loc18_:BitmapCollider = new BitmapCollider();
         _loc18_.addAccelerationToVelocityVector = true;
         _loc20_.add(_loc18_);
         if(param9 == null)
         {
            param9 = new MotionControlBase();
            param9.acceleration = 400;
            param9.stoppingFriction = 100;
            param9.accelerationFriction = 200;
            param9.freeMovement = true;
            param9.rotationDeterminesAcceleration = true;
            param9.moveFactorMultiplier = 0.1;
         }
         _loc20_.add(param9);
         if(param12 == null)
         {
            param12 = new Vehicle();
            param12.onlyRotateOnAccelerate = false;
         }
         _loc20_.add(param12);
         var _loc16_:MotionControl = new MotionControl();
         if(param6)
         {
            _loc20_.add(new Player());
         }
         else
         {
            _loc16_.forceTarget = true;
         }
         _loc20_.add(_loc16_);
         var _loc17_:Sleep = new Sleep();
         _loc17_.ignoreOffscreenSleep = true;
         _loc20_.add(_loc17_);
         var _loc14_:TargetEntity = new TargetEntity();
         _loc14_.target = param5;
         _loc14_.applyCameraOffset = true;
         if(!param6)
         {
            _loc14_.applyCameraOffset = false;
         }
         _loc20_.add(_loc14_);
         if(param13)
         {
            addDynamicCollisionComponents(_loc20_);
         }
         _loc20_.add(new MotionTarget());
         _loc20_.add(new Navigation());
         _loc20_.add(new RadialCollider());
         _loc20_.add(new SceneCollider());
         _loc20_.add(new ZoneCollider());
         _loc20_.add(new MotionBounds(param4));
         _loc20_.add(new Audio());
         _loc20_.add(new HitAudio());
         _loc20_.add(new CurrentHit());
         if(_audioGroup)
         {
            _audioGroup.addAudioToEntity(_loc20_);
         }
         return _loc20_;
      }
      
      public function addDynamicCollisionComponents(param1:Entity, param2:Number = 1) : void
      {
         param1.add(new SceneObjectCollider());
         param1.add(new CircularCollider());
         param1.add(new Mass(param2));
         param1.add(new SceneObjectHit());
      }
   }
}

