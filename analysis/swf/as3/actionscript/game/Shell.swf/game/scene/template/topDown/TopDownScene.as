package game.scene.template.topDown
{
   import ash.core.Entity;
   import engine.components.Display;
   import game.components.animation.procedural.PerspectiveAnimation;
   import game.data.animation.procedural.PerspectiveAnimationLayerParser;
   import game.data.vehicle.VehicleData;
   import game.scene.template.AudioGroup;
   import game.scene.template.GameScene;
   import game.scene.template.VehicleGroup;
   import game.systems.hit.SceneObjectHitCircleSystem;
   
   public class TopDownScene extends GameScene
   {
      
      protected var _vehicleGroup:VehicleGroup;
      
      public function TopDownScene()
      {
         super();
      }
      
      override protected function addGroups() : void
      {
         super.addGroups();
         _vehicleGroup = new VehicleGroup();
         super.addChildGroup(_vehicleGroup);
         _vehicleGroup.setupScene(this,super.hitContainer,super.getGroupById("audioGroup") as AudioGroup);
         _vehicleGroup.allVehiclesLoaded.addOnce(allVehiclesLoaded);
         _vehicleGroup.vehicleLoaded.add(vehicleLoaded);
         super.addSystem(new SceneObjectHitCircleSystem());
      }
      
      protected function loadVehicle(param1:VehicleData) : void
      {
         _vehicleGroup.createVehicle(param1);
      }
      
      protected function loadVehicleFromTemplateId(param1:String, param2:Number = NaN, param3:Number = NaN, param4:String = null) : void
      {
         _vehicleGroup.createVehicleFromTemplateId(param1,param2,param3,param4);
      }
      
      protected function vehicleLoaded(param1:Entity) : void
      {
      }
      
      protected function allVehiclesLoaded() : void
      {
         super.setTarget(super.getEntityById("player"));
      }
      
      protected function addPerspectiveAnimation(param1:Entity, param2:String, param3:Number = 0.05) : void
      {
         var _loc5_:Display = param1.get(Display);
         var _loc4_:PerspectiveAnimationLayerParser = new PerspectiveAnimationLayerParser();
         var _loc6_:PerspectiveAnimation = new PerspectiveAnimation();
         _loc6_.baseStep = param3;
         _loc6_.layers = _loc4_.parse(super.getData(param2),_loc5_.displayObject);
         param1.add(_loc6_);
      }
   }
}

