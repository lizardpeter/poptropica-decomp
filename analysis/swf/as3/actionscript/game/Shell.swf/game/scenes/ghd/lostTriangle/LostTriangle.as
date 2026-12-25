package game.scenes.ghd.lostTriangle
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.CharacterMovement;
   import game.components.input.Input;
   import game.creators.animation.FSMStateCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.display.BitmapWrapper;
   import game.scene.template.CharacterGroup;
   import game.scenes.ghd.GalacticHotDogEvents;
   import game.scenes.ghd.ghostShip.GhostShip;
   import game.scenes.ghd.lostTriangle.components.JetpackHealth;
   import game.scenes.ghd.lostTriangle.nodes.JetPackStateNode;
   import game.scenes.ghd.lostTriangle.states.JetPackHover;
   import game.scenes.ghd.lostTriangle.states.JetPackHurt;
   import game.scenes.ghd.lostTriangle.states.JetPackPropel;
   import game.scenes.ghd.lostTriangle.states.JetPackState;
   import game.scenes.ghd.neonWiener.NeonWiener;
   import game.scenes.shrink.carGame.creators.RaceSegmentCreator;
   import game.scenes.survival5.chase.scenes.EndlessRunnerScene;
   import game.systems.entity.character.DialogInteractionSystem;
   import game.systems.hit.BaseGroundHitSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.NavigationSystem;
   import game.ui.elements.DualTextDialogPicturePopup;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.utils.LoopingSceneUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.ZeroCounter;
   import org.flintparticles.common.displayObjects.Ring;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.AccelerateToPoint;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.zones.PointZone;
   
   public class LostTriangle extends EndlessRunnerScene
   {
      
      private const SPACE_SUIT:String = "ghd_spacesuit";
      
      private const FAILED_LOST_TRIANGLE:String = "failed_lost_triangle";
      
      private var _events:GalacticHotDogEvents;
      
      public function LostTriangle()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ghd/lostTriangle/";
         _events = new GalacticHotDogEvents();
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addBaseSystems() : void
      {
         super.addBaseSystems();
         super.removeSystemByClass(BaseGroundHitSystem);
         addSystem(new MotionControlBaseSystem(),10);
      }
      
      override protected function addCharacters() : void
      {
         var charContainer:DisplayObjectContainer = _hitContainer ? _hitContainer : super.groupContainer;
         var characterGroup:CharacterGroup = new CharacterGroup();
         characterGroup.setupScene(this,charContainer,super.getData("npcs.xml"),addLoopers,super.sceneData.startPosition != null);
         super.addSystem(new DialogInteractionSystem(),114);
         super.addSystem(new NavigationSystem(),2);
      }
      
      protected function addLoopers() : void
      {
         var raceObstacleCreator:RaceSegmentCreator = new RaceSegmentCreator();
         var data:XML = SceneUtil.mergeSharedData(this,"segmentPatterns.xml","ignore");
         raceObstacleCreator.createSegments(this,data,_hitContainer,_audioGroup,allCharactersLoaded);
      }
      
      override public function loaded() : void
      {
         var spatial:Spatial = null;
         var number:int = 0;
         super.loaded();
         this.shellApi.setUserField("current_planet","LostTriangle",this.shellApi.island,true);
         optimizeAssets();
         shellApi.eventTriggered.add(eventTriggers);
         setupPlayer();
         LoopingSceneUtils.createMotion(this,cameraStationary,finishedRace);
         super.triggerLayers();
         super.triggerObstacles();
         var characterMotion:CharacterMotionControl = player.get(CharacterMotionControl);
         var motion:Motion = player.get(Motion);
         motion.maxVelocity.y = motion.velocity.y = motion.previousAcceleration.y = motion.acceleration.y = motion.lastVelocity.y = characterMotion.gravity = motion.maxVelocity.x = motion.velocity.x = motion.previousAcceleration.x = motion.acceleration.x = motion.lastVelocity.x = 0;
         for(number = 1; number < 3; )
         {
            spatial = getEntityById("topMiasma" + number).get(Spatial);
            spatial.y = (shellApi.viewportHeight + spatial.height) * -0.5 * shellApi.viewportScale;
            spatial = getEntityById("bottomMiasma" + number).get(Spatial);
            spatial.y = (shellApi.viewportHeight - spatial.height) * 0.5 * shellApi.viewportScale;
            number++;
         }
      }
      
      override protected function setupPlayer(fileName:String = "motionMaster.xml") : void
      {
         var number:int = 0;
         var emitter2D:Emitter2D = null;
         var type:String = null;
         var fsmState:JetPackState = null;
         super.setupPlayer(fileName);
         CharacterMovement(player.get(CharacterMovement)).active = false;
         var skinParts:Array = ["mouth","facial","hair","shirt","pack","overshirt"];
         var values:Array = ["5","ghd_spacesuit","1","1","ghd_spacesuit","ghd_spacesuit"];
         for(number = 0; number < values.length; )
         {
            SkinUtils.setSkinPart(player,skinParts[number],values[number],false,null,true);
            number++;
         }
         player.add(new JetpackHealth());
         var spatial:Spatial = player.get(Spatial);
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(new Ring(5,7));
         emitter2D = new Emitter2D();
         emitter2D.counter = new ZeroCounter();
         emitter2D.addInitializer(new BitmapImage(bitmapData,true,35));
         emitter2D.addInitializer(new Position(new PointZone(new Point(-20,0))));
         emitter2D.addInitializer(new Lifetime(0.5));
         emitter2D.addInitializer(new ColorInit(15658734,16777215));
         emitter2D.addAction(new Fade(1,0.25));
         emitter2D.addAction(new ScaleImage(0.4,1.5));
         emitter2D.addAction(new AccelerateToPoint(500,-500,750));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         var exhaust:Entity = EmitterCreator.create(this,_hitContainer,emitter2D,0,0,null,"exhaustEmitter",spatial,false);
         var display:Display = exhaust.get(Display);
         display.moveToBack();
         var fsmControl:FSMControl = player.get(FSMControl);
         fsmControl.removeAll();
         var stateCreator:FSMStateCreator = new FSMStateCreator();
         var stateClasses:Vector.<Class> = new <Class>[JetPackHover,JetPackHurt,JetPackPropel];
         stateCreator.createStateSet(stateClasses,player,JetPackStateNode);
         fsmControl.setState("hover");
         var hoverState:JetPackHover = fsmControl.getState("hover") as JetPackHover;
         SceneUtil.getInput(this).inputDown.add(hoverState.onActiveInput);
         SceneUtil.getInput(this).inputUp.add(hoverState.onInactiveInput);
         var input:Input = shellApi.inputEntity.get(Input);
         for each(type in JetPackState.STATES)
         {
            fsmState = fsmControl.getState(type) as JetPackState;
            fsmState.init(input,exhaust.get(Emitter));
         }
         spatial.x = 100;
         spatial.y = 325;
      }
      
      private function optimizeAssets() : void
      {
         var clip:DisplayObject = _hitContainer["ghostShip"];
         var wrapper:BitmapWrapper = DisplayUtils.convertToBitmapSprite(clip);
         var entity:Entity = EntityUtils.createSpatialEntity(this,wrapper.sprite);
         entity.add(new Id("ghostShip"));
      }
      
      protected function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var losePopup:DualTextDialogPicturePopup = null;
         if(event == "failed_lost_triangle")
         {
            losePopup = new DualTextDialogPicturePopup(overlayContainer,false,true);
            losePopup.updateText("You got caught in the debris field.",null,"try again","give up");
            losePopup.configData("losePopup.swf","scenes/ghd/lostTriangle/");
            losePopup.buttonClicked.addOnce(restartChoice);
            addChildGroup(losePopup);
         }
      }
      
      private function restartChoice(restart:Boolean) : void
      {
         if(restart)
         {
            shellApi.loadScene(LostTriangle);
         }
         else
         {
            shellApi.loadScene(NeonWiener);
         }
      }
      
      override protected function finishedRace(... args) : void
      {
         SceneUtil.lockInput(this);
         var ghostShip:Entity = getEntityById("ghostShip");
         var spatial:Spatial = ghostShip.get(Spatial);
         var characterMotion:CharacterMotionControl = player.get(CharacterMotionControl);
         var motion:Motion = player.get(Motion);
         motion.maxVelocity.y = motion.velocity.y = motion.previousAcceleration.y = motion.acceleration.y = motion.lastVelocity.y = characterMotion.gravity = 0;
         var tween:Tween = new Tween();
         tween.to(spatial,5,{
            "x":820,
            "onComplete":enterGhostShip
         });
         ghostShip.add(tween);
         var jetpackHealth:JetpackHealth = player.get(JetpackHealth);
         jetpackHealth.complete = true;
      }
      
      private function enterGhostShip(... args) : void
      {
         shellApi.loadScene(GhostShip);
      }
   }
}

