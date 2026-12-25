package game.scenes.examples.standaloneCamera
{
   import ash.core.Entity;
   import engine.components.Camera;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.TargetSpatial;
   import game.data.scene.SceneParser;
   import game.scene.template.CameraGroup;
   import game.systems.input.MotionControlInputMapSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   
   public class StandaloneCamera extends Scene
   {
      
      private var _hitContainer:DisplayObjectContainer;
      
      private var _target:Entity;
      
      public function StandaloneCamera()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/standaloneCamera/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loadAssets);
         super.loadFiles(["scene.xml"]);
      }
      
      override public function loaded() : void
      {
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.setupScene(this,0.75);
         _hitContainer = Display(super.getEntityById("hits").get(Display)).displayObject;
         setupMotionTarget();
         super.loaded();
      }
      
      protected function loadAssets() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(super.sceneData.assets);
      }
      
      private function setupSimpleTarget() : void
      {
         _target = new Entity();
         _target.add(new Display(_hitContainer["target"]));
         _target.add(new Spatial());
         var followTargetSystem:FollowTargetSystem = new FollowTargetSystem();
         EntityUtils.followTarget(_target,super.shellApi.inputEntity,0.02,null,true);
         super.addSystem(followTargetSystem,10);
         var cameraEntity:Entity = super.getEntityById("camera");
         var cameraTarget:TargetSpatial = cameraEntity.get(TargetSpatial);
         cameraTarget.target = _target.get(Spatial);
         super.addEntity(_target);
      }
      
      private function setupMotionTarget() : void
      {
         _target = new Entity();
         var motion:Motion = new Motion();
         motion.friction = new Point(100,100);
         motion.maxVelocity = new Point(720,960);
         motion.minVelocity = new Point(30,0);
         var motionControlBase:MotionControlBase = new MotionControlBase();
         motionControlBase.freeMovement = true;
         motionControlBase.acceleration = 400;
         _target.add(motionControlBase);
         _target.add(new MotionTarget());
         _target.add(motion);
         _target.add(new Display(_hitContainer["target"]));
         _target.add(new Spatial());
         _target.add(new MotionControl());
         super.addSystem(new MoveToTargetSystem(super.shellApi.viewportWidth,super.shellApi.viewportHeight),7);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new PositionSmoothingSystem(),81);
         super.addSystem(new MotionControlInputMapSystem(),2);
         super.addSystem(new TargetEntitySystem(),2);
         super.addSystem(new MotionControlBaseSystem(),7);
         super.addSystem(new MotionTargetSystem(),7);
         MotionUtils.followInputEntity(_target,super.shellApi.inputEntity,true);
         var cameraEntity:Entity = super.getEntityById("camera");
         var cameraTarget:TargetSpatial = cameraEntity.get(TargetSpatial);
         cameraTarget.target = _target.get(Spatial);
         var camera:Camera = cameraEntity.get(Camera);
         camera.scaleMotionTarget = motion;
         camera.scaleByMotion = true;
         super.addEntity(_target);
      }
   }
}

