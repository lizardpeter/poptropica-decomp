package game.scenes.examples.particlesExample
{
   import ash.core.Entity;
   import engine.group.Group;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.creators.entity.EmitterCreator;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.examples.particlesExample.particles.ParticleExample1;
   import game.util.BitmapUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Pulse;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.displayObjects.Star;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.ChooseInitializer;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ExternalImage;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.common.initializers.SharedImage;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.AntiGravity;
   import org.flintparticles.twoD.actions.CircularAcceleration;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.LinearDrag;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.actions.ScaleAll;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Rotation;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.renderers.BitmapRenderer;
   import org.flintparticles.twoD.zones.DiscSectorZone;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.PointZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class ParticlesExample extends PlatformerGameScene
   {
      
      private var _showerEntity:Entity;
      
      public function ParticlesExample()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/particlesExample/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         particleExamples();
      }
      
      private function particleExamples() : void
      {
         basicEmitter();
         customEmitter();
         bitmapEmitter();
         bitmapRendererEmitter();
         externalAssetEmitter();
         viewportEmitter();
      }
      
      private function basicEmitter() : void
      {
         var group:Group = this;
         var container:DisplayObjectContainer = super._hitContainer;
         var emitter:ParticleExample1 = new ParticleExample1();
         emitter.init();
         var offsetX:int = 500;
         var offsetY:int = 800;
         var basicEmitter:Entity = EmitterCreator.create(group,container,emitter,offsetX,offsetY);
         var emitter1:ParticleExample1 = new ParticleExample1();
         emitter1.init();
         EmitterCreator.create(this,super._hitContainer,emitter1,600,800);
      }
      
      private function customEmitter() : void
      {
         var emitter:Emitter2D = new Emitter2D();
         emitter.counter = new Random(10,30);
         emitter.addInitializer(new ImageClass(Dot,[2,16711935],true));
         emitter.addInitializer(new Position(new DiscZone(null,20)));
         emitter.addInitializer(new Velocity(new LineZone(new Point(-50,-60),new Point(50,-60))));
         emitter.addInitializer(new Lifetime(1,1.25));
         emitter.addAction(new Age(Quadratic.easeIn));
         emitter.addAction(new Move());
         emitter.addAction(new Accelerate(0,200));
         EmitterCreator.create(this,super._hitContainer,emitter,800,800);
         var emitter2:Emitter2D = new Emitter2D();
         emitter2.counter = new Steady(10);
         emitter2.addInitializer(new ImageClass(Star,[8],true));
         emitter2.addInitializer(new ColorInit(10027025,4456703));
         emitter2.addInitializer(new AlphaInit(1,2));
         emitter2.addInitializer(new Position(new RectangleZone(-25,-25,25,25)));
         emitter2.addInitializer(new Velocity(new LineZone(new Point(-50,-120),new Point(50,-80))));
         emitter2.addInitializer(new Lifetime(1,2));
         emitter2.addAction(new Age(Quadratic.easeIn));
         emitter2.addAction(new Move());
         emitter2.addAction(new Accelerate(0,200));
         emitter2.addAction(new RandomDrift(15,15));
         emitter2.addAction(new Fade());
         emitter2.addAction(new ScaleImage(1,0.2));
         EmitterCreator.create(this,super._hitContainer,emitter2,900,800);
      }
      
      private function bitmapEmitter() : void
      {
         var shardAsset:MovieClip = super.getAsset("shard.swf") as MovieClip;
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(shardAsset);
         var bitmapEmitter:Emitter2D = new Emitter2D();
         bitmapEmitter.counter = new Pulse(3,20);
         bitmapEmitter.addInitializer(new BitmapImage(bitmapData));
         bitmapEmitter.addInitializer(new Lifetime(12,15));
         bitmapEmitter.addInitializer(new Velocity(new DiscZone(new Point(0,0),200,-10)));
         bitmapEmitter.addInitializer(new ScaleImageInit(0.1,0.7));
         bitmapEmitter.addAction(new Age());
         bitmapEmitter.addAction(new Move());
         bitmapEmitter.addAction(new RotateToDirection());
         bitmapEmitter.addAction(new Accelerate(0,620));
         var emitterEntity:Entity = EmitterCreator.create(this,super._hitContainer,bitmapEmitter,1100,700);
      }
      
      private function bitmapRendererEmitter() : void
      {
         var emitter:Emitter2D = new Emitter2D();
         var count:uint = 500;
         emitter.counter = new Random(count / 10,count);
         var blend_mode:String = "normal";
         var image_weights:Array = [0.5,0.25,0.15,0.1];
         emitter.addInitializer(new SharedImage(new Dot(4,4279793832,blend_mode)));
         emitter.addInitializer(new Position(new PointZone(new Point(0,0))));
         emitter.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),200,100,0,3.141592653589793 / 12)));
         emitter.addInitializer(new Lifetime(0.25,1));
         emitter.addAction(new Age());
         emitter.addAction(new Move());
         emitter.addAction(new ScaleAll(1,0));
         emitter.addAction(new RandomDrift(150,150));
         emitter.addAction(new Accelerate(0,500));
         var x_offset:uint = 1300;
         var y_offset:uint = 800;
         var buffer:uint = 10;
         var canvas_rect:Rectangle = new Rectangle(x_offset - buffer,y_offset - buffer,200,250);
         var renderer:BitmapRenderer = new BitmapRenderer(canvas_rect,false);
         var emitterEntity:Entity = EmitterCreator.createBitmapRenderer(this,super._hitContainer,renderer,emitter,x_offset,y_offset,null,"",null);
      }
      
      private function bitmapRendererEmitter2() : void
      {
         var emitter:Emitter2D = new Emitter2D();
         var count:uint = 500;
         emitter.counter = new Random(count / 10,count);
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(new Dot(4,4279793832));
         emitter.addInitializer(new BitmapImage(bitmapData));
         emitter.addInitializer(new Position(new PointZone(new Point(0,0))));
         emitter.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),200,100,0,3.141592653589793 / 12)));
         emitter.addInitializer(new Lifetime(0.25,1));
         emitter.addAction(new Age());
         emitter.addAction(new Move());
         emitter.addAction(new ScaleAll(1,0));
         emitter.addAction(new RandomDrift(150,150));
         emitter.addAction(new Accelerate(0,500));
         var x_offset:uint = 1500;
         var y_offset:uint = 800;
         var emitterEntity:Entity = EmitterCreator.create(this,super._hitContainer,emitter,x_offset,y_offset);
      }
      
      private function externalAssetEmitter() : void
      {
         var assetEmitter:Emitter2D = new Emitter2D();
         var colors:Array = [16727614,16750848,16512004,6749952,889330,10778321,15663205];
         assetEmitter.counter = new Pulse(2,5);
         assetEmitter.addInitializer(new ChooseInitializer([new ExternalImage("assets/particles/skull.swf")]));
         assetEmitter.addInitializer(new Lifetime(12,30));
         assetEmitter.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),200,10,-3.141592653589793,0)));
         assetEmitter.addInitializer(new Position(new DiscZone(new Point(0,0),4)));
         assetEmitter.addInitializer(new Rotation(0,3.141592653589793 * 2));
         assetEmitter.addInitializer(new ScaleImageInit(0.4,0.5));
         assetEmitter.addAction(new Age());
         assetEmitter.addAction(new Move());
         assetEmitter.addAction(new Accelerate(0,320));
         assetEmitter.addAction(new LinearDrag(2));
         assetEmitter.addAction(new AntiGravity(100,100,100,4));
         assetEmitter.addAction(new CircularAcceleration(100,3));
         assetEmitter.addAction(new RandomDrift(300));
         EmitterCreator.create(this,super._hitContainer,assetEmitter,1500,700);
      }
      
      private function viewportEmitter() : void
      {
         var viewportEmitter:Emitter2D = new Emitter2D();
         var box:Rectangle = new Rectangle(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         viewportEmitter.counter = new Random(1,5);
         viewportEmitter.addInitializer(new ImageClass(Blob,[2,16777215],true));
         viewportEmitter.addInitializer(new Position(new RectangleZone(box.left,box.top,box.right,1)));
         viewportEmitter.addInitializer(new Velocity(new LineZone(new Point(-100,50),new Point(100,200))));
         viewportEmitter.addInitializer(new ScaleImageInit(0.75,1.25));
         viewportEmitter.addAction(new Move());
         viewportEmitter.addAction(new RandomDrift(300,-25));
         viewportEmitter.addAction(new DeathZone(new RectangleZone(box.left - box.width,box.top - box.height,box.right * 2,box.bottom * 2),true));
         EmitterCreator.create(this,super.overlayContainer,viewportEmitter);
      }
   }
}

