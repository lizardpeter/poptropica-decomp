package game.scenes.mocktropica.hangar
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Children;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.BitmapCharacter;
   import game.components.entity.character.Talk;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.motion.Edge;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.AnimationSlotCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Cry;
   import game.data.animation.entity.character.DuckNinja;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Hurt;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.basement.Basement;
   import game.scenes.mocktropica.basement.MatrixDissolveEmitter;
   import game.scenes.mocktropica.megaFightingBots.MegaFightingBots;
   import game.scenes.virusHunter.shipDemo.components.Current;
   import game.scenes.virusHunter.shipDemo.systems.CurrentSystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Hangar extends PlatformerGameScene
   {
      
      private static const FLASH_VALUE:uint = 1;
      
      private static const DIM_VALUE:Number = 0.3;
      
      private static const DIM_SPEED:Number = 0.75;
      
      private static const COMPUTER_VENT_VELOCITY:uint = 555;
      
      private static const ROOM_VENT_VELOCITY:uint = 250;
      
      private var _dialogTimedEvent:TimedEvent;
      
      private var _events:MocktropicaEvents;
      
      private var matrixDissolveEmitter:MatrixDissolveEmitter;
      
      private var matrixDissolve:Entity;
      
      public function Hangar()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/hangar/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.addSystem(new CurrentSystem());
         super.addSystem(new ThresholdSystem(),2);
         _events = super.events as MocktropicaEvents;
         setupBucketBot();
         setupScene();
         super.shellApi.eventTriggered.add(eventTriggers);
         trace(super.shellApi.sceneManager.previousScene);
         if(super.shellApi.sceneManager.previousScene == "game.scenes.mocktropica.basement::Basement")
         {
            Display(player.get(Display)).alpha = 0;
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,initDisolve));
            matrixDissolveEmitter = new MatrixDissolveEmitter();
            matrixDissolve = EmitterCreator.create(this,super._hitContainer,matrixDissolveEmitter,0,0,player,"dissolveEntity",player.get(Spatial));
            this.getEntityById("dissolveEntity").get(Display).alpha = 0.8;
            matrixDissolveEmitter.init();
         }
         super.loaded();
      }
      
      private function setupScene() : void
      {
         var entity:Entity = null;
         var clip:MovieClip = null;
         var number:uint = 0;
         var motion:Motion = null;
         var spatial:* = null;
         var sceneInteraction:SceneInteraction = null;
         var timeline:Timeline = null;
         var audio:Audio = null;
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         for(number = 1; number < 7; )
         {
            clip = _hitContainer["glow" + number];
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Tween());
            dimLights(entity,0.3);
            number++;
         }
         for(number = 1; number < 5; )
         {
            clip = _hitContainer["ringGlow" + number];
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Tween());
            dimLights(entity,0.3);
            number++;
         }
         for(number = 1; number < 3; )
         {
            clip = _hitContainer["vent" + number];
            entity = EntityUtils.createMovingEntity(this,clip);
            motion = entity.get(Motion);
            motion.rotationVelocity = 555;
            number++;
         }
         for(number = 1; number < 3; )
         {
            clip = _hitContainer["roomVent" + number];
            entity = EntityUtils.createMovingEntity(this,clip);
            motion = entity.get(Motion);
            motion.rotationVelocity = 250;
            number++;
         }
         entity = EntityUtils.createSpatialEntity(this,_hitContainer["console"]);
         entity.add(new Id("console")).add(new Tween()).add(new AudioRange(600,0,1));
         audioGroup.addAudioToEntity(entity);
         entity = EntityUtils.createSpatialEntity(this,_hitContainer["arena"]);
         entity.add(new Id("arena")).add(new Tween());
         Display(entity.get(Display)).alpha = 0;
         entity = EntityUtils.createSpatialEntity(this,_hitContainer["popHQ"]);
         entity.add(new Id("popHQ")).add(new Tween());
         Display(entity.get(Display)).alpha = 0;
         entity = getEntityById("screenInteraction");
         sceneInteraction = entity.get(SceneInteraction);
         sceneInteraction.offsetY = 100;
         sceneInteraction.reached.add(megaConsole);
         var current:Current = new Current(250,250,160,40,0,50,80,3,40092);
         var electricity:Entity = EntityUtils.createSpatialEntity(this,new Sprite(),_hitContainer["consoleCurrentContainer"]);
         electricity.add(current);
         current = new Current(110,110,180,40,0,50,100,2,40092);
         electricity = EntityUtils.createSpatialEntity(this,new Sprite(),_hitContainer["resultsCurrentContainer"]);
         electricity.add(current);
         current = new Current(220,220,80,40,0,50,50,2,40092);
         electricity = EntityUtils.createSpatialEntity(this,new Sprite(),_hitContainer["arenaCurrentContainer"]);
         electricity.add(current);
         for(number = 1; number < 6; )
         {
            current = new Current(180,180,5,40,0,5,50,3,16777215);
            electricity = EntityUtils.createSpatialEntity(this,new Sprite(),_hitContainer["gateCurrent" + number]);
            electricity.add(current);
            number++;
         }
         for(number = 1; number < 7; )
         {
            current = new Current(400,400,5,80,0,5,50,3,16777215);
            electricity = EntityUtils.createSpatialEntity(this,new Sprite(),_hitContainer["ringCurrent" + number]);
            electricity.add(current);
            number++;
         }
         entity = EntityUtils.createSpatialEntity(this,_hitContainer["results"]);
         TimelineUtils.convertClip(_hitContainer["results"],this,entity);
         timeline = entity.get(Timeline);
         for(number = 1; number < 4; )
         {
            entity = EntityUtils.createSpatialEntity(this,_hitContainer["buzz" + number]);
            entity.add(new Id("buzz")).add(new AudioRange(600,0,1));
            audioGroup.addAudioToEntity(entity);
            audio = entity.get(Audio);
            audio.play("effects/electric_buzz_01_loop.mp3",true,"position");
            number++;
         }
         for(number = 1; number < 5; )
         {
            entity = EntityUtils.createMovingEntity(this,_hitContainer["debris" + number]);
            entity.add(new Id("debris" + number));
            Display(entity.get(Display)).visible = false;
            number++;
         }
         if(super.shellApi.checkEvent("defeated_mfb"))
         {
            timeline.gotoAndStop(1);
            runToBucketBot();
         }
         clip = _hitContainer["window"];
         entity = EntityUtils.createSpatialEntity(this,clip);
         entity.add(new Id("window"));
         audioGroup.addAudioToEntity(entity);
         TimelineUtils.convertClip(clip,this,entity);
         timeline = entity.get(Timeline);
         timeline.gotoAndStop(0);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var entity:* = null;
         var _loc6_:String = event;
         if("hertz_rejoined" === _loc6_)
         {
            super.shellApi.loadScene(Basement,800,900);
         }
      }
      
      private function dimLights(entity:Entity, percent:Number) : void
      {
         var newPercent:Number = NaN;
         var display:Display = entity.get(Display);
         var tween:Tween = entity.get(Tween);
         if(percent == 1)
         {
            newPercent = 0.3;
         }
         else
         {
            newPercent = 1;
         }
         tween.to(display,0.75,{
            "alpha":percent,
            "onComplete":dimLights,
            "onCompleteParams":[entity,newPercent]
         });
      }
      
      private function setupBucketBot() : void
      {
         var entity:Entity = null;
         var clip:MovieClip = _hitContainer["bucketBot"];
         entity = TimelineUtils.convertAllClips(clip,entity,this);
         entity.add(new Id("bucketBot"));
         var timeline:Timeline = entity.get(Timeline);
         timeline.handleLabel("step",bucketBotStep,false);
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(entity);
         entity.add(new Display(clip));
         entity.add(new Spatial());
         EntityUtils.syncSpatial(entity.get(Spatial),clip);
         CharUtils.assignDialog(entity,this,"bucketBot",true,-0.22,0.8);
         Talk(entity.get(Talk)).instances.push("body");
         Talk(entity.get(Talk)).talkLabel = "talk";
         Talk(entity.get(Talk)).mouthDefaultLabel = "idle";
         entity.add(new BitmapCharacter());
         ToolTipCreator.addUIRollover(entity,"click");
         InteractionCreator.addToEntity(entity,["click"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.offsetX = -Edge(entity.get(Edge)).rectangle.left;
         sceneInteraction.offsetY = 0;
         sceneInteraction.reached.removeAll();
         entity.add(sceneInteraction).add(new Tween());
      }
      
      private function bucketBotStep(... args) : void
      {
         var audio:Audio = getEntityById("bucketBot").get(Audio);
         audio.playCurrentAction("trigger");
      }
      
      private function megaConsole(character:Entity, interactionEnt:Entity) : void
      {
         var entity:Entity = getEntityById("console");
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("trigger");
         var tween:Tween = entity.get(Tween);
         var display:Display = entity.get(Display);
         tween.to(display,1,{
            "alpha":0,
            "onComplete":showChoices
         });
      }
      
      private function showChoices() : void
      {
         var entity:Entity = getEntityById("popHQ");
         var tween:Tween = entity.get(Tween);
         var display:Display = entity.get(Display);
         tween.to(display,1,{"alpha":1});
         entity = getEntityById("arena");
         tween = entity.get(Tween);
         display = entity.get(Display);
         tween.to(display,1,{
            "alpha":1,
            "onComplete":chooseYourFate
         });
      }
      
      private function chooseYourFate() : void
      {
         var interaction:Interaction = null;
         var entity:Entity = getEntityById("arena");
         InteractionCreator.addToEntity(entity,["click"]);
         interaction = entity.get(Interaction);
         interaction.click.add(intoTheArena);
         entity = getEntityById("popHQ");
         InteractionCreator.addToEntity(entity,["click"]);
         interaction = entity.get(Interaction);
         interaction.click.add(startDissolve);
      }
      
      private function intoTheArena(entity:Entity) : void
      {
         var spatial:Spatial = null;
         var timeline:Timeline = null;
         var tween:Tween = null;
         entity = getEntityById("bucketBot");
         spatial = entity.get(Spatial);
         tween = entity.get(Tween);
         SceneUtil.lockInput(this);
         SceneUtil.setCameraTarget(this,entity);
         if(spatial.scaleX > -1)
         {
            spatial.scaleX *= -1;
         }
         timeline = entity.get(Timeline);
         timeline.gotoAndPlay("walkStart");
         timeline = entity.get(Children).children[0].get(Timeline);
         timeline.gotoAndStop("happy");
         tween.to(spatial,5,{
            "x":2000,
            "onComplete":readyToFight
         });
         var test:Spatial = player.get(Spatial);
         trace(test.x + "  y : " + test.y);
      }
      
      private function readyToFight() : void
      {
         var entity:Entity = null;
         var timeline:Timeline = null;
         entity = getEntityById("bucketBot");
         timeline = entity.get(Children).children[0].get(Timeline);
         timeline.gotoAndPlay("idle");
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,launchMFB));
      }
      
      private function launchMFB() : void
      {
         super.shellApi.loadScene(MegaFightingBots);
      }
      
      public function initDisolve() : void
      {
         var spatial:Spatial = player.get(Spatial);
         var tween:Tween = new Tween();
         SceneUtil.lockInput(this);
         player.add(tween);
         tween.to(spatial,1,{
            "x":900,
            "y":1020,
            "ease":Sine.easeInOut,
            "onComplete":materialize
         });
      }
      
      private function materialize() : void
      {
         var spatial:Spatial = player.get(Spatial);
         var tween:Tween = player.get(Tween);
         tween.to(player.get(Display),1.8,{
            "alpha":1,
            "ease":Sine.easeInOut,
            "onComplete":regainControl
         });
      }
      
      private function regainControl() : void
      {
         SceneUtil.lockInput(this,false);
         CharUtils.setDirection(player,true);
      }
      
      private function startDissolve(entity:Entity) : void
      {
         matrixDissolveEmitter = new MatrixDissolveEmitter();
         matrixDissolve = EmitterCreator.create(this,super._hitContainer,matrixDissolveEmitter,0,0,player,"dissolveEntity",player.get(Spatial));
         this.getEntityById("dissolveEntity").get(Display).alpha = 0.8;
         matrixDissolveEmitter.init();
         player.add(new Tween());
         player.get(Tween).to(player.get(Display),1.8,{
            "alpha":0,
            "ease":Sine.easeInOut,
            "onComplete":goInComputer
         });
      }
      
      private function goInComputer() : void
      {
         var spatial:Spatial = player.get(Spatial);
         var tween:Tween = player.get(Tween);
         tween.to(spatial,0.2,{
            "x":300,
            "y":920,
            "ease":Sine.easeInOut,
            "onComplete":returnToBasement
         });
      }
      
      private function returnToBasement() : void
      {
         super.shellApi.loadScene(Basement,800,900);
      }
      
      private function runToBucketBot() : void
      {
         var timeline:Timeline = null;
         var entity:Entity = getEntityById("bucketBot");
         var sleep:Sleep = entity.get(Sleep);
         sleep.ignoreOffscreenSleep = true;
         var spatial:Spatial = entity.get(Spatial);
         var tween:Tween = entity.get(Tween);
         SceneUtil.lockInput(this);
         timeline = entity.get(Timeline);
         timeline.gotoAndPlay("walkStart");
         timeline = entity.get(Children).children[0].get(Timeline);
         timeline.gotoAndStop("happy");
         tween.from(spatial,4,{
            "x":2000,
            "onComplete":sendInHertz
         });
         CharUtils.moveToTarget(player,1090,920,true);
      }
      
      private function sendInHertz() : void
      {
         var timeline:Timeline = null;
         var number:int = 0;
         var threshold:Threshold = null;
         var rotation:Number = NaN;
         var velocity:Number = NaN;
         var entity:Entity = getEntityById("bucketBot");
         var audioGroup:AudioGroup = getGroupById("audioGroup") as AudioGroup;
         timeline = entity.get(Timeline);
         timeline.gotoAndPlay("idle");
         entity = getEntityById("window");
         SceneUtil.setCameraTarget(this,entity);
         entity = getEntityById("hertz");
         var sleep:Sleep = entity.get(Sleep);
         var spatial:Spatial = entity.get(Spatial);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         var motion:Motion = new Motion();
         entity.add(motion);
         CharUtils.setAnim(entity,Hurt);
         motion.rotationVelocity = 360;
         motion.velocity.x = -400;
         motion.velocity.y = -MotionUtils.GRAVITY;
         motion.acceleration = new Point(4,MotionUtils.GRAVITY);
         threshold = new Threshold("x","<");
         threshold.threshold = 1550;
         threshold.entered.addOnce(shatterGlass);
         entity.add(threshold);
         for(number = 1; number < 5; )
         {
            entity = getEntityById("debris" + number);
            Display(entity.get(Display)).visible = true;
            motion = entity.get(Motion);
            rotation = Math.random() * 180 + 180;
            velocity = Math.random() * 60 + 350;
            motion.rotationVelocity = rotation;
            motion.velocity.x = -velocity;
            motion.velocity.y = -MotionUtils.GRAVITY + 100;
            motion.acceleration = new Point(4,MotionUtils.GRAVITY);
            entity.add(new Id("debris" + number));
            audioGroup.addAudioToEntity(entity);
            threshold = new Threshold("y",">");
            threshold.threshold = 940;
            threshold.entered.addOnce(Command.create(stopMotion,entity));
            entity.add(threshold);
            number++;
         }
      }
      
      private function stopMotion(entity:Entity) : void
      {
         var spatial:Spatial = entity.get(Spatial);
         var motion:Motion = entity.get(Motion);
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("trigger");
         var tween:Tween = new Tween();
         motion.rotationVelocity = 0;
         entity.add(tween);
         MotionUtils.zeroMotion(entity);
         tween.to(spatial,0.2,{
            "x":spatial.x - 50,
            "y":1020
         });
      }
      
      private function shatterGlass() : void
      {
         var entity:Entity = getEntityById("window");
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("trigger");
         var timeline:Timeline = entity.get(Timeline);
         var playerSpatial:Spatial = player.get(Spatial);
         timeline.gotoAndPlay("break");
         entity = getEntityById("hertz");
         SceneUtil.setCameraTarget(this,entity);
         CharUtils.moveToTarget(entity,playerSpatial.x - 100,playerSpatial.y - 20,false,hertzGrovel);
      }
      
      private function hertzGrovel(entity:Entity) : void
      {
         var animationSlot:Entity = null;
         var motion:Motion = entity.get(Motion);
         var spatial:Spatial = entity.get(Spatial);
         motion.rotationVelocity = 0;
         spatial.rotation = 0;
         CharUtils.setDirection(entity,true);
         CharUtils.setDirection(player,false);
         var sequence:Vector.<Class> = new Vector.<Class>();
         sequence.push(Cry,Grief);
         CharUtils.setAnimSequence(entity,sequence,true);
         var rigAnim:RigAnimation = CharUtils.getRigAnim(entity,1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(entity);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = DuckNinja;
         rigAnim.addParts("hand1","hand2","arm1","arm2","body","neck","leg2","leg1");
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,hertzReturns));
      }
      
      private function hertzReturns() : void
      {
         var entity:Entity = getEntityById("hertz");
         var dialog:Dialog = entity.get(Dialog);
         dialog.sayById("monster");
      }
   }
}

