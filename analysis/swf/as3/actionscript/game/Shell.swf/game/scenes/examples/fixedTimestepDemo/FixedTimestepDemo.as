package game.scenes.examples.fixedTimestepDemo
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.hit.CurrentHit;
   import game.components.motion.Edge;
   import game.components.motion.SceneObjectMotion;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.examples.fixedTimestepDemo.components.FixedTimeDemo;
   import game.scenes.examples.fixedTimestepDemo.components.VariableTimeDemo;
   import game.scenes.examples.fixedTimestepDemo.systems.FixedTimeDemoSystem;
   import game.scenes.examples.fixedTimestepDemo.systems.VariableTimeDemoSystem;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   
   public class FixedTimestepDemo extends PlatformerGameScene
   {
      
      private var _erraticFPS:Boolean = false;
      
      private var _fpsIndex:int = 0;
      
      private var _erraticFPSTimer:TimedEvent;
      
      private var _boxGroup:Group;
      
      public function FixedTimestepDemo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/fixedTimestepDemo/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         createButtons();
         _boxGroup = new Group();
         super.addChildGroup(_boxGroup);
         super.addSystem(new FixedTimeDemoSystem(),2);
         super.addSystem(new VariableTimeDemoSystem(),2);
         super.addSystem(new SceneObjectMotionSystem(),15);
         var entity:Entity = new Entity();
         entity.add(new Display(MovieClip(super._hitContainer).fixedTimeOutput));
         entity.add(new FixedTimeDemo());
         entity.add(new Id("fixedCounter"));
         super.addEntity(entity);
         entity = new Entity();
         entity.add(new Display(MovieClip(super._hitContainer).variableTimeOutput));
         entity.add(new VariableTimeDemo());
         entity.add(new Id("variableCounter"));
         super.addEntity(entity);
      }
      
      private function createButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",16,14017023);
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).timestepToggleButton,this,handleToggleTimestep);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).timestepToggleButton,"Fixed Timestep",labelFormat,"centered");
         MovieClip(super._hitContainer).timestepToggleLight.gotoAndStop("on");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).launchBoxButton,this,handleLaunchBox);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).launchBoxButton,"Launch Box",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).launch50BoxButton,this,handleLaunch50Box);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).launch50BoxButton,"Launch 50 Boxes",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).framerateToggleButton,this,handleCycleFPS);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).framerateToggleButton,"Cycle FPS",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).erraticFPSToggleButton,this,handleErraticFPS);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).erraticFPSToggleButton,"Erratic FPS",labelFormat,"centered");
         MovieClip(super._hitContainer).erraticFPSToggleLight.gotoAndStop("off");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).resetTimerButton,this,handleResetTimer);
         ButtonCreator.addLabel(MovieClip(super._hitContainer).resetTimerButton,"Reset Counters",labelFormat,"centered");
      }
      
      private function handleResetTimer(... args) : void
      {
         FixedTimeDemo(super.getEntityById("fixedCounter").get(FixedTimeDemo)).totalUpdates = 0;
         VariableTimeDemo(super.getEntityById("variableCounter").get(VariableTimeDemo)).totalUpdates = 0;
      }
      
      private function handleErraticFPS(... args) : void
      {
         _erraticFPS = !_erraticFPS;
         var clip:MovieClip = MovieClip(super._hitContainer).erraticFPSToggleLight;
         if(_erraticFPS)
         {
            clip.gotoAndStop("on");
            if(_erraticFPSTimer == null)
            {
               _erraticFPSTimer = SceneUtil.addTimedEvent(this,new TimedEvent(0.1,0,pickRandomFPS,true));
            }
            else
            {
               _erraticFPSTimer.start();
            }
         }
         else
         {
            clip.gotoAndStop("off");
            _erraticFPSTimer.stop();
         }
      }
      
      private function handleLaunchBox(button:Entity) : void
      {
         makeBox();
      }
      
      private function handleToggleTimestep(button:Entity) : void
      {
         super.systemManager.updateComplete.addOnce(toggleTimestep);
      }
      
      private function handleLaunch50Box(button:Entity) : void
      {
         super.removeGroup(_boxGroup,true);
         super.systemManager.updateComplete.addOnce(startBoxLaunch);
      }
      
      private function startBoxLaunch() : void
      {
         _boxGroup = new Group();
         super.addChildGroup(_boxGroup);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.1,50,makeBox,true));
      }
      
      private function handleCycleFPS(button:Entity) : void
      {
         if(_erraticFPS)
         {
            handleErraticFPS();
         }
         var fps:Array = [60,30,20,10,5];
         _fpsIndex++;
         if(_fpsIndex == fps.length)
         {
            _fpsIndex = 0;
         }
         MovieClip(super._hitContainer).framerateToggleText.text = fps[_fpsIndex];
         super.shellApi.setFPS(fps[_fpsIndex]);
      }
      
      private function toggleTimestep() : void
      {
         super.systemManager.fixedTimestepUpdates = !super.systemManager.fixedTimestepUpdates;
         var clip:MovieClip = MovieClip(super._hitContainer).timestepToggleLight;
         if(super.systemManager.fixedTimestepUpdates)
         {
            clip.gotoAndStop("on");
         }
         else
         {
            clip.gotoAndStop("off");
         }
      }
      
      private function makeBox() : void
      {
         loadBox(460,3800);
      }
      
      private function loadBox(x:Number, y:Number) : void
      {
         super.loadFile("box.swf",boxLoaded,x,y);
      }
      
      private function boxLoaded(clip:MovieClip, x:Number, y:Number) : void
      {
         if(!super.systemManager.updating)
         {
            createBox(clip,x,y);
         }
         else
         {
            super.systemManager.updateComplete.addOnce(Command.create(createBox,clip,x,y));
         }
      }
      
      private function createBox(clip:MovieClip, x:Number, y:Number) : void
      {
         var sceneObjectMotion:SceneObjectMotion = null;
         super._hitContainer.addChild(clip);
         var box:Entity = new Entity();
         var motion:Motion = new Motion();
         motion.velocity = new Point(350,-800);
         motion.friction = new Point(400,0);
         motion.maxVelocity = new Point(1000,1000);
         motion.minVelocity = new Point(0,0);
         motion.acceleration = new Point(0,MotionUtils.GRAVITY);
         motion.restVelocity = 100;
         box.add(new Spatial(x,y));
         box.add(new Display(clip));
         box.add(motion);
         box.add(new Edge(-25,-25,50,50));
         box.add(new PlatformCollider());
         box.add(new SceneCollider());
         box.add(new BitmapCollider());
         box.add(new CurrentHit());
         box.add(new WaterCollider());
         box.add(new Id("box"));
         box.add(new MotionBounds(super.sceneData.bounds));
         sceneObjectMotion = new SceneObjectMotion();
         sceneObjectMotion.rotateByPlatform = false;
         sceneObjectMotion.rotateByVelocity = false;
         sceneObjectMotion.platformFriction = 1500;
         box.add(sceneObjectMotion);
         _boxGroup.addEntity(box);
      }
      
      private function pickRandomFPS() : void
      {
         var randomFPS:Number = Utils.randInRange(5,60);
         MovieClip(super._hitContainer).framerateToggleText.text = randomFPS;
         super.shellApi.setFPS(randomFPS);
      }
   }
}

