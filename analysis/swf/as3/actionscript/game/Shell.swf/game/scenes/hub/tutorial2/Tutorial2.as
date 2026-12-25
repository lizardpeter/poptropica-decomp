package game.scenes.hub.tutorial2
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.display.BitmapWrapper;
   import game.data.scene.hit.MovingHitData;
   import game.data.tutorials.ShapeData;
   import game.data.tutorials.StepData;
   import game.data.tutorials.TextData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.hub.HubEvents;
   import game.scenes.hub.shared.managers.ShardManager;
   import game.scenes.hub.town.Town;
   import game.ui.costumizer.Costumizer;
   import game.ui.hud.Hud;
   import game.ui.tutorial.TutorialGroup;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.ColorsInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class Tutorial2 extends PlatformerGameScene
   {
      
      private const TUTORIAL_OVERLAY_ALPHA:Number = 0.5;
      
      private const TUTORIAL_SINGLE_ALPHA:Number = 0.65;
      
      private const TUTORIAL_COLOR:Number = 0;
      
      private var _shardManager:ShardManager;
      
      private var _tutorialGroup:TutorialGroup;
      
      private var _homeEvents:HubEvents;
      
      private var _randomGlint:TimedEvent;
      
      private var _glint:Entity;
      
      public function Tutorial2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/tutorial2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         shellApi.loadScene(Town,50,790);
      }
      
      override public function loaded() : void
      {
         _homeEvents = super.events as HubEvents;
         super.loaded();
         setupConveyor();
         setupWindmill();
         setupPlaneSmoke();
         setupWrench();
         _shardManager = new ShardManager(this);
         _shardManager.addShards(super._hitContainer);
         this.shellApi.eventTriggered.add(handleEventTriggered);
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var hud:Hud = null;
         var stepDatas:Vector.<StepData> = undefined;
         var shapes:Vector.<ShapeData> = undefined;
         var texts:Vector.<TextData> = undefined;
         var hudButton:Entity = null;
         var hudButtonSpatial:Spatial = null;
         var clickHud:StepData = null;
         var clickCostumizer:StepData = null;
         if(event == "gotItem_medalHub")
         {
            this.shellApi.removeItem("medalShards","hub");
         }
         else if(event == "costumize")
         {
            hud = getGroupById("hud") as Hud;
            stepDatas = new Vector.<StepData>();
            shapes = new Vector.<ShapeData>();
            texts = new Vector.<TextData>();
            hudButton = hud.getButtonById("Hud");
            hudButtonSpatial = hudButton.get(Spatial);
            shapes.push(new ShapeData("circle",new Point(hudButtonSpatial.x,hudButtonSpatial.y),60,60,"greenShirt",null,null,hudButton.get(Interaction)));
            texts.push(new TextData("First, press the menu button.","tutorialwhite",new Point(shellApi.viewportWidth - 400,100)));
            clickHud = new StepData("hud",0.65,TUTORIAL_COLOR,1.5,true,shapes,texts);
            stepDatas.push(clickHud);
            shapes = new Vector.<ShapeData>();
            texts = new Vector.<TextData>();
            shapes.push(new ShapeData("circle",new Point(shellApi.viewportWidth - 200,42),40,40,"npc",null,costumizerLoaded,null,hud.openingHudElement));
            texts.push(new TextData("Now, press the green shirt.","tutorialwhite",new Point(shellApi.viewportWidth - 500,100)));
            clickCostumizer = new StepData("greenShirt",0.5,TUTORIAL_COLOR,2,true,shapes,texts);
            stepDatas.push(clickCostumizer);
            _tutorialGroup = new TutorialGroup(overlayContainer,stepDatas);
            _tutorialGroup.complete.addOnce(tutorialFinished);
            this.addChildGroup(_tutorialGroup);
            _tutorialGroup.start();
         }
         else if(event == "gotItem_wrench")
         {
            removeGlint();
         }
      }
      
      private function setupWrench() : void
      {
         var wrenchPosition:Point = null;
         var clip:MovieClip = null;
         if(!shellApi.checkItemEvent("wrench"))
         {
            wrenchPosition = EntityUtils.getPosition(super.getEntityById("wrench"));
            clip = _hitContainer["sparkle"];
            DisplayUtils.moveToTop(clip);
            clip.scaleX = clip.scaleY = 0.6;
            clip.x = wrenchPosition.x - 14;
            clip.y = wrenchPosition.y - 5;
            _glint = TimelineUtils.convertClip(clip,this,null,null,false);
            randomGlint();
         }
         else
         {
            removeGlint();
         }
      }
      
      private function removeGlint() : void
      {
         var clip:MovieClip = null;
         if(_glint != null)
         {
            super.removeEntity(_glint);
            _glint = null;
            if(_randomGlint)
            {
               _randomGlint.stop();
               _randomGlint = null;
            }
         }
         else
         {
            clip = _hitContainer["sparkle"];
            if(clip != null)
            {
               _hitContainer.removeChild(clip);
            }
         }
      }
      
      private function randomGlint() : void
      {
         _randomGlint = SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 4 + 2,1,playGlint));
      }
      
      private function playGlint() : void
      {
         _glint.get(Timeline).gotoAndPlay("glint");
         randomGlint();
      }
      
      private function tutorialFinished(group:DisplayGroup) : void
      {
         this.shellApi.triggerEvent("goggles_costumized",true);
      }
      
      private function costumizerLoaded() : void
      {
         var costumizer:Costumizer = getGroupById("costumizer") as Costumizer;
         var costumeNPC:Entity = getEntityById("crash");
         var costumeUILoc:Point = DisplayUtils.localToLocal(costumeNPC.get(Display).displayObject,overlayContainer);
         costumeUILoc.x = costumeUILoc.x - 60;
         costumeUILoc.y -= 100;
         var shapes:Vector.<ShapeData> = new Vector.<ShapeData>();
         var texts:Vector.<TextData> = new Vector.<TextData>();
         shapes.push(new ShapeData("rectangle",costumeUILoc,115,155,"hatsOrParts",null,null,null,costumizer.onNPCSelected));
         texts.push(new TextData("This shows who you can borrow parts from.","tutorialwhite",new Point(shellApi.viewportWidth / 2 - 150,125 * shellApi.viewportHeight / 640)));
         texts.push(new TextData("Press me next.","tutorialwhite",new Point(costumeUILoc.x - 80,costumeUILoc.y - 50)));
         var clickLady:StepData = new StepData("npc",0.5,TUTORIAL_COLOR,3,true,shapes,texts);
         _tutorialGroup.addStep(clickLady);
         costumizer.ready.addOnce(costumizerReady);
      }
      
      private function costumizerReady(group:Group) : void
      {
         var costumizer:Costumizer = group as Costumizer;
         var shapes:Vector.<ShapeData> = new Vector.<ShapeData>();
         var texts:Vector.<TextData> = new Vector.<TextData>();
         shapes.push(new ShapeData("rectangle",new Point(100,100),shellApi.viewportWidth / 2 - 150,shellApi.viewportHeight - 100,"accept",null,null,null,costumizer.onNPCPartSelected));
         texts.push(new TextData("Welcome to the Costumizer!","tutorialwhite",new Point(shellApi.viewportWidth / 2 - 25,150 * shellApi.viewportHeight / 640)));
         texts.push(new TextData("Press the parts of my outfit to try them on.","tutorialwhite",new Point(shellApi.viewportWidth / 2 - 25,400 * shellApi.viewportHeight / 640)));
         var clickHatOrParts:StepData = new StepData("hatsOrParts",0.65,TUTORIAL_COLOR,2,true,shapes,texts);
         _tutorialGroup.addStep(clickHatOrParts);
         shapes = new Vector.<ShapeData>();
         texts = new Vector.<TextData>();
         shapes.push(new ShapeData("rectangle",new Point(225,shellApi.viewportHeight - 95),100,90,"accept",null,null,null,costumizer.onPartTraySelected));
         var acceptSpatial:Spatial = costumizer.acceptButton.get(Spatial);
         var cancelSpatial:Spatial = costumizer.cancelButton.get(Spatial);
         shapes = new Vector.<ShapeData>();
         texts = new Vector.<TextData>();
         shapes.push(new ShapeData("circle",new Point(acceptSpatial.x,acceptSpatial.y),50,50,null,null,null,costumizer.acceptButton.get(Interaction)));
         shapes.push(new ShapeData("circle",new Point(cancelSpatial.x,cancelSpatial.y),50,50,null,null,null,costumizer.cancelButton.get(Interaction)));
         texts.push(new TextData("That looks great on you!","tutorialwhite",new Point(shellApi.viewportWidth / 2 - 150,shellApi.viewportHeight / 2 + 100)));
         texts.push(new TextData("Press the checkmark to keep this new look.","tutorialwhite",new Point(325 * shellApi.viewportWidth / 960,125)));
         texts.push(new TextData("Press the X to return to your old look.","tutorialwhite",new Point(650 * shellApi.viewportWidth / 960,125)));
         var accept:StepData = new StepData("accept",0.65,TUTORIAL_COLOR,0.5,true,shapes,texts);
         _tutorialGroup.addStep(accept);
      }
      
      private function setupPlaneSmoke() : void
      {
         var emitter2D:Emitter2D = new Emitter2D();
         emitter2D.counter = new Random(4,8);
         emitter2D.addInitializer(new ImageClass(Blob,[20]));
         emitter2D.addInitializer(new ScaleImageInit(0.7,1.5));
         emitter2D.addInitializer(new Position(new LineZone(new Point(-20,0),new Point(20,0))));
         emitter2D.addInitializer(new Velocity(new LineZone(new Point(0,-60),new Point(0,-80))));
         emitter2D.addInitializer(new Lifetime(2,4));
         emitter2D.addInitializer(new ColorsInit([4473924,5592405,6710886,7829367]));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         emitter2D.addAction(new RandomDrift(250,50));
         emitter2D.addAction(new ScaleImage(0.5,1.5));
         emitter2D.addAction(new Fade());
         emitter2D.addAction(new Accelerate(-80,-60));
         var entity:Entity = EmitterCreator.create(this,this._hitContainer,emitter2D,0,0,null,"planeSmoke");
         var spatial:Spatial = entity.get(Spatial);
         spatial.x = 1734;
         spatial.y = 836;
         var display:DisplayObject = entity.get(Display).displayObject;
         display.parent.setChildIndex(display,0);
         entity.add(new Sleep());
         this.convertToBitmap(this._hitContainer["planeSheet"]);
      }
      
      private function setupWindmill() : void
      {
         var background:Entity = super.getEntityById("animations");
         var display:Display = background.get(Display);
         var clip:MovieClip = display.displayObject["windmillBlades"];
         var windmill:Entity = new Entity();
         var motion:Motion = new Motion();
         motion.rotationVelocity = 40;
         var wrapper:BitmapWrapper = super.convertToBitmapSprite(clip);
         super.convertToBitmapSprite(display.displayObject["windmillBase"]);
         windmill.add(motion);
         windmill.add(new Spatial());
         windmill.add(new Sleep());
         windmill.add(new Display(wrapper.sprite));
         clip.mouseEnabled = false;
         clip.mouseChildren = false;
         super.addEntity(windmill);
      }
      
      private function setupConveyor() : void
      {
         MovieClip(super._hitContainer).conveyorArt.mouseChildren = true;
         MovieClip(super._hitContainer).conveyorArt.mouseEnabled = false;
         MovieClip(super._hitContainer).conveyorArt.conveyorButton.mouseEnabled = true;
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).conveyorArt.conveyorButton,this,handleConveyorClicked);
         MovieClip(super._hitContainer).conveyorArt.conveyorButton.mouseChildren = false;
         MovieClip(super._hitContainer).conveyorArt.conveyorButton.buttonStates.gotoAndStop(1);
         var conveyor:Entity = getEntityById("conveyor");
         TimelineUtils.convertClip(MovieClip(super._hitContainer).conveyorArt.prop1.blade,this,null,conveyor);
         TimelineUtils.convertClip(MovieClip(super._hitContainer).conveyorArt.prop2.blade,this,null,conveyor);
         var audioRange:AudioRange = new AudioRange(1200,0,1,Quad.easeIn);
         conveyor.add(audioRange).add(new Audio());
         Audio(getEntityById("conveyor").get(Audio)).play("effects/Plane_H_loop_01_loop.mp3",true,"position",0.65);
      }
      
      private function handleConveyorClicked(entity:Entity) : void
      {
         MovieClip(super._hitContainer).conveyorArt.conveyorButton.buttonStates.gotoAndStop(2);
         var conveyor:Entity = super.getEntityById("conveyor");
         var movingHitData:MovingHitData = conveyor.get(MovingHitData);
         AudioUtils.play(this,"effects/ping_05.mp3");
         if(movingHitData.pause)
         {
            movingHitData.pause = false;
         }
         Audio(conveyor.get(Audio)).stop("effects/Plane_H_loop_01_loop.mp3","effects");
         Audio(conveyor.get(Audio)).play("effects/Plane_L_loop_01_loop.mp3",true,"position");
      }
   }
}

