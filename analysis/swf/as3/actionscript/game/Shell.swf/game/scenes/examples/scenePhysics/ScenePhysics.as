package game.scenes.examples.scenePhysics
{
   import ash.core.Entity;
   import engine.components.Camera;
   import engine.components.Id;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.collider.RectangularCollider;
   import game.components.entity.collider.SceneObjectCollider;
   import game.components.hit.SceneObjectHit;
   import game.components.input.Input;
   import game.components.motion.Mass;
   import game.components.motion.SceneObjectMotion;
   import game.creators.motion.SceneObjectCreator;
   import game.scene.template.PlatformerGameScene;
   import game.systems.hit.SceneObjectHitCircleSystem;
   import game.systems.hit.SceneObjectHitRectSystem;
   import game.util.Utils;
   
   public class ScenePhysics extends PlatformerGameScene
   {
      
      private const MAX_OBJECTS:int = 10;
      
      private var _totalObjects:int;
      
      private var _sceneObjectCreator:SceneObjectCreator;
      
      public function ScenePhysics()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/scenePhysics/";
         super.initialScale = 1;
         super.minCameraScale = 0.5;
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _sceneObjectCreator = new SceneObjectCreator();
         Input(super.shellApi.inputEntity.get(Input)).inputUp.add(createSceneObject);
         super.addSystem(new SceneObjectHitRectSystem());
         super.addSystem(new SceneObjectHitCircleSystem());
         super.player.add(new SceneObjectCollider());
         super.player.add(new RectangularCollider());
         super.player.add(new Mass(100));
      }
      
      private function createBox(input:Input) : void
      {
         var entity:Entity = null;
         var sceneObjectMotion:SceneObjectMotion = null;
         _totalObjects++;
         if(_totalObjects == 10)
         {
            Input(super.shellApi.inputEntity.get(Input)).inputUp.remove(createBox);
         }
         var targetX:Number = super.shellApi.globalToScene(input.target.x,"x");
         var targetY:Number = super.shellApi.globalToScene(input.target.y,"y");
         sceneObjectMotion = new SceneObjectMotion();
         sceneObjectMotion.rotateByPlatform = true;
         sceneObjectMotion.rotateByVelocity = false;
         sceneObjectMotion.platformFriction = 500;
         entity = _sceneObjectCreator.createBox("scenes/examples/scenePhysics/box.swf",0,super.hitContainer,targetX,targetY,null,null,super.sceneData.bounds,this,objectLoaded,null,200,true);
         entity.add(new SceneObjectCollider());
         entity.add(new RectangularCollider());
      }
      
      private function createSceneObject(input:Input) : void
      {
         var motion:* = null;
         var sceneObjectMotion:* = null;
         var entity:Entity = null;
         _totalObjects++;
         if(_totalObjects == 10)
         {
            Input(super.shellApi.inputEntity.get(Input)).inputUp.remove(createSceneObject);
         }
         var rand:Number = Utils.randInRange(0,2);
         var targetX:Number = super.shellApi.globalToScene(input.target.x,"x");
         var targetY:Number = super.shellApi.globalToScene(input.target.y,"y");
         if(rand == 0)
         {
            entity = _sceneObjectCreator.create("scenes/examples/standaloneMotion/ball2.swf",0.7,super.hitContainer,targetX,targetY,null,null,super.sceneData.bounds,this,objectLoaded);
            entity.add(new SceneObjectHit());
            entity.add(new Id("ball"));
         }
         else if(rand == 1)
         {
            entity = _sceneObjectCreator.createCircle("scenes/examples/standaloneMotion/ball3.swf",0.9,super.hitContainer,targetX,targetY,motion,null,super.sceneData.bounds,this,objectLoaded);
         }
         else
         {
            entity = _sceneObjectCreator.createBox("scenes/examples/scenePhysics/box.swf",0.1,super.hitContainer,targetX,targetY,motion,null,super.sceneData.bounds,this,objectLoaded,null,200);
         }
      }
      
      private function objectLoaded(entity:Entity) : void
      {
         trace("object loaded!");
      }
      
      public function cycleZoom() : void
      {
         var cameraEntity:Entity = super.getEntityById("camera");
         var camera:Camera = cameraEntity.get(Camera);
         if(camera.scaleTarget == 0.5)
         {
            camera.scaleTarget = 2;
         }
         else if(camera.scaleTarget == 2)
         {
            camera.scaleTarget = 1;
         }
         else
         {
            camera.scaleTarget = 0.5;
         }
      }
   }
}

