package game.scenes.examples.standaloneCollision
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.RadialCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.hit.CurrentHit;
   import game.components.input.Input;
   import game.components.motion.Edge;
   import game.components.motion.SceneObjectMotion;
   import game.data.scene.SceneParser;
   import game.scene.template.CollisionGroup;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.SceneObjectMotionSystem;
   
   public class StandaloneCollision extends Scene
   {
      
      private var _hitContainer:DisplayObjectContainer;
      
      public function StandaloneCollision()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/standaloneCollision/";
         super.init(container);
         load();
      }
      
      protected function loadAssets() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         super.shellApi.fileLoadComplete.addOnce(loaded);
         var allFiles:Array = super.sceneData.assets.concat(super.sceneData.data);
         super.loadFiles(allFiles);
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loadAssets);
         super.loadFiles(["scene.xml"]);
      }
      
      override public function loaded() : void
      {
         _hitContainer = super.groupContainer.addChild(super.getAsset("interactive.swf",true)) as MovieClip;
         super.addSystem(new RenderSystem(),92);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new PositionSmoothingSystem(),81);
         super.addSystem(new SceneObjectMotionSystem(),2);
         Input(super.shellApi.inputEntity.get(Input)).inputDown.add(handleInputDown);
         var collisionGroup:CollisionGroup = new CollisionGroup();
         collisionGroup.setupScene(this,super.getData("hits.xml",true),_hitContainer,null,true);
         super.loaded();
      }
      
      private function ballLoaded(clip:MovieClip, x:Number, y:Number, motionType:String, wildcard:Number = 0) : void
      {
         var entity:Entity = new Entity();
         var spatial:Spatial = new Spatial();
         spatial.x = x;
         spatial.y = y;
         entity.add(spatial);
         _hitContainer.addChild(clip);
         entity.add(new Display(clip));
         var motion:Motion = new Motion();
         motion.friction = new Point(0.1,0);
         motion.maxVelocity = new Point(720,960);
         motion.minVelocity = new Point(30,0);
         motion.acceleration = new Point(0,700);
         motion.velocity = new Point(Math.random() * 600 - 300,-200 + Math.random() * -200);
         entity.add(motion);
         var edge:Edge = new Edge();
         edge.unscaled.setTo(-25,-25,50,50);
         entity.add(edge);
         entity.add(new SceneObjectMotion());
         entity.add(new BitmapCollider());
         entity.add(new RadialCollider());
         entity.add(new PlatformCollider());
         entity.add(new SceneCollider());
         entity.add(new CurrentHit());
         entity.add(new MotionBounds(super.sceneData.bounds));
         super.addEntity(entity);
      }
      
      private function handleInputDown(input:Input) : void
      {
         super.loadFile("ball2.swf",ballLoaded,input.target.x,input.target.y,"velocity");
      }
   }
}

