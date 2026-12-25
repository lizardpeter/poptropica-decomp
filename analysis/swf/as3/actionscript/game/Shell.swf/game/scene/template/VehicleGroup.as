package game.scene.template
{
   import ash.core.Entity;
   import com.poptropica.Assert;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.scene.VehicleCreator;
   import game.data.vehicle.VehicleData;
   import game.managers.TemplateManager;
   import game.systems.animation.procedural.PerspectiveAnimationSystem;
   import game.systems.input.MotionControlInputMapSystem;
   import game.systems.motion.AccelerateToTargetRotationSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.systems.motion.VehicleMotionSystem;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   
   public class VehicleGroup extends Group
   {
      
      public static const GROUP_ID:String = "vehicleGroup";
      
      public var allVehiclesLoaded:Signal;
      
      public var vehicleLoaded:Signal;
      
      private var _loading:int = 0;
      
      private var _vehicleCreator:VehicleCreator;
      
      private var _container:DisplayObjectContainer;
      
      private var _targetGroup:Scene;
      
      private var _templateManager:TemplateManager;
      
      public function VehicleGroup()
      {
         super();
         super.id = "vehicleGroup";
      }
      
      public function setupScene(param1:Scene, param2:DisplayObjectContainer, param3:AudioGroup) : void
      {
         _targetGroup = param1;
         _container = param2;
         _vehicleCreator = new VehicleCreator(param3);
         var _loc4_:XML = param1.getData("templates.xml");
         if(_loc4_ != null)
         {
            _templateManager = new TemplateManager();
            _templateManager.init(_targetGroup,_loc4_);
         }
         param1.addSystem(new VehicleMotionSystem(),15);
         param1.addSystem(new RotateToTargetSystem(),10);
         param1.addSystem(new MoveToTargetSystem(super.shellApi.viewportWidth,super.shellApi.viewportHeight),7);
         param1.addSystem(new MotionControlInputMapSystem(),2);
         param1.addSystem(new MotionTargetSystem(),10);
         param1.addSystem(new MotionControlBaseSystem(),10);
         param1.addSystem(new AccelerateToTargetRotationSystem(),10);
         param1.addSystem(new NavigationSystem(),2);
         param1.addSystem(new DestinationSystem(),2);
         param1.addSystem(new TargetEntitySystem(),2);
         param1.addSystem(new PerspectiveAnimationSystem(),25);
         this.vehicleLoaded = new Signal(Entity);
         this.allVehiclesLoaded = new Signal();
      }
      
      public function createVehicleFromTemplateId(param1:String, param2:Number = NaN, param3:Number = NaN, param4:String = null) : Entity
      {
         var _loc5_:Entity = null;
         if(_templateManager != null)
         {
            _loc5_ = _templateManager.makeFromTemplates(param1,_container,assetLoaded);
            if(!isNaN(param2) && !isNaN(param3))
            {
               _loc5_.add(new Spatial(param2,param3));
            }
            if(param4 != null)
            {
               _loc5_.add(new Id(param4));
            }
            _loading = _loading + 1;
            return _loc5_;
         }
         Assert.error("Template Manager is null!");
         return null;
      }
      
      public function createVehicle(param1:VehicleData) : Entity
      {
         var _loc2_:Entity = null;
         _loc2_ = _vehicleCreator.createFromVehicleData(_container,_targetGroup.sceneData.bounds,param1);
         _targetGroup.addEntity(_loc2_);
         EntityUtils.loadAndSetToDisplay(_container,param1.url,_loc2_,_targetGroup,assetLoaded,true);
         _loading = _loading + 1;
         return _loc2_;
      }
      
      private function assetLoaded(param1:MovieClip, param2:Entity) : void
      {
         this.vehicleLoaded.dispatch(param2);
         _loading = _loading - 1;
         if(_loading == 0)
         {
            allLoaded();
         }
      }
      
      private function allLoaded() : void
      {
         this.allVehiclesLoaded.dispatch();
      }
   }
}

