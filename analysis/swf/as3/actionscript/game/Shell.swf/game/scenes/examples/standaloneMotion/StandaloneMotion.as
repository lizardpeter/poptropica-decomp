package game.scenes.examples.standaloneMotion
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import engine.systems.TweenSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.input.Input;
   import game.components.motion.Edge;
   import game.components.motion.SceneObjectMotion;
   import game.components.motion.WaveMotion;
   import game.data.WaveMotionData;
   import game.systems.input.InteractionSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.systems.motion.WaveMotionSystem;
   
   public class StandaloneMotion extends Scene
   {
      
      public function StandaloneMotion()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/standaloneMotion/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["background.swf"]);
      }
      
      override public function loaded() : void
      {
         var background:MovieClip = super.groupContainer.addChild(super.getAsset("background.swf",true)) as MovieClip;
         background.width = super.shellApi.viewportWidth;
         background.height = super.shellApi.viewportHeight;
         super.addSystem(new RenderSystem(),92);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new PositionSmoothingSystem(),81);
         super.addSystem(new TweenSystem(),2);
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new WaveMotionSystem(),10);
         super.addSystem(new BoundsCheckSystem(),12);
         super.addSystem(new SceneObjectMotionSystem(),2);
         super.loadFile("ball.swf",ballLoaded,400,400,"tween");
         super.loadFile("ball3.swf",ballLoaded,super.shellApi.viewportWidth * 0.5 - 80,super.shellApi.viewportHeight * 0.5,"wave",0);
         super.loadFile("ball3.swf",ballLoaded,super.shellApi.viewportWidth * 0.5,super.shellApi.viewportHeight * 0.5,"wave",3.141592653589793 / 4);
         super.loadFile("ball3.swf",ballLoaded,super.shellApi.viewportWidth * 0.5 + 80,super.shellApi.viewportHeight * 0.5,"wave",3.141592653589793 / 2);
         super.loadFile("ball.swf",ballLoaded,400,400,"follow");
         Input(super.shellApi.inputEntity.get(Input)).inputDown.add(handleInputDown);
         super.loaded();
      }
      
      private function ballLoaded(clip:MovieClip, x:Number, y:Number, motionType:String, wildcard:Number = 0) : void
      {
         var waveMotionData:WaveMotionData = null;
         var waveMotion:WaveMotion = null;
         var motion:Motion = null;
         var edge:Edge = null;
         var boundsRect:Rectangle = null;
         var motionBounds:MotionBounds = null;
         var entity:Entity = new Entity();
         var spatial:Spatial = new Spatial();
         spatial.x = x;
         spatial.y = y;
         entity.add(spatial);
         entity.add(new Display(clip));
         super.groupContainer.addChild(clip);
         switch(motionType)
         {
            case "tween":
               entity.add(new Tween());
               applyTween(entity);
               break;
            case "wave":
               spatial.scale = 1.4;
               waveMotionData = new WaveMotionData();
               waveMotion = new WaveMotion();
               waveMotionData.property = "y";
               waveMotionData.magnitude = 20;
               waveMotionData.rate = 0.1;
               waveMotionData.radians = wildcard;
               waveMotionData.type = "sin";
               waveMotion.data.push(waveMotionData);
               waveMotionData = new WaveMotionData();
               waveMotionData.property = "scaleX";
               waveMotionData.magnitude = -0.075;
               waveMotionData.rate = 0.1;
               waveMotionData.radians = wildcard;
               waveMotionData.type = "sin";
               waveMotion.data.push(waveMotionData);
               entity.add(waveMotion);
               entity.add(new SpatialAddition());
               break;
            case "velocity":
               motion = new Motion();
               motion.friction = new Point(0.1,0);
               motion.maxVelocity = new Point(720,960);
               motion.minVelocity = new Point(30,0);
               motion.acceleration = new Point(0,700);
               motion.velocity = new Point(Math.random() * 600 - 300,-200 + Math.random() * -200);
               entity.add(motion);
               edge = new Edge();
               edge.unscaled.setTo(-25,-25,50,50);
               entity.add(edge);
               boundsRect = new Rectangle(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight * 0.85);
               motionBounds = new MotionBounds(boundsRect);
               entity.add(motionBounds);
               entity.add(new SceneObjectMotion());
               break;
            case "follow":
         }
         super.addEntity(entity);
      }
      
      private function applyTween(entity:Entity) : void
      {
         var tween:Tween = entity.get(Tween);
         tween.to(entity.get(Spatial),2,{
            "x":Math.random() * super.shellApi.viewportWidth,
            "y":Math.random() * super.shellApi.viewportHeight,
            "ease":Sine.easeInOut,
            "onComplete":applyTween,
            "onCompleteParams":[entity]
         });
      }
      
      private function handleInputDown(input:Input) : void
      {
         super.loadFile("ball2.swf",ballLoaded,input.target.x,input.target.y,"velocity");
      }
   }
}

