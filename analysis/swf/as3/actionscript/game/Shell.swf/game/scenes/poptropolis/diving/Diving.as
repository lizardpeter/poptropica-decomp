package game.scenes.poptropolis.diving
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.animation.FSMControl;
   import game.components.timeline.Timeline;
   import game.creators.animation.FSMStateCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stomp;
   import game.data.character.LookData;
   import game.scenes.poptropolis.common.PoptropolisScene;
   import game.scenes.poptropolis.diving.particles.Splash;
   import game.scenes.poptropolis.diving.states.DiveJumpState;
   import game.scenes.poptropolis.diving.ui.DivingRoutine;
   import game.scenes.poptropolis.shared.Poptropolis;
   import game.scenes.poptropolis.shared.data.MatchType;
   import game.scenes.poptropolis.shared.data.Matches;
   import game.systems.motion.FollowTargetSystem;
   import game.util.ArrayUtils;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.TribeUtils;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class Diving extends PoptropolisScene
   {
      
      private var _spinSoundEntity:Entity;
      
      private var _audio:Audio;
      
      private var _routineHud:DivingRoutine;
      
      private var _curveEntity:Entity;
      
      private var _starEntity:Entity;
      
      private var _difficultyLevel:Number;
      
      private var _round:Number;
      
      private var _playerScore:Number;
      
      private var _roundScore:Number;
      
      private var _routines:Vector.<Vector.<Vector.<int>>>;
      
      private var _currentRoutine:Vector.<int>;
      
      private var _currentSpinDirection:int;
      
      private var _currentSpinIndex:int;
      
      public function Diving()
      {
         super();
         super.defaultCursor = "target";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/diving/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         this.initGame();
         super.addSystem(new FollowTargetSystem());
         super.createExitBtn(false,"bottomRight");
         var playerLook:LookData = SkinUtils.getLook(super.player);
         super.applyTribalLook(playerLook,TribeUtils.getTribeOfPlayer(super.shellApi));
         SkinUtils.applyLook(player,playerLook,false,onLookApplied);
      }
      
      private function initGame() : void
      {
         DisplayUtils.moveToOverUnder(player.get(Display).displayObject,super._hitContainer["front_mc"],false);
         CharUtils.lockControls(player,true,true);
         CharUtils.stateDrivenOff(player);
         var stateCreator:FSMStateCreator = new FSMStateCreator();
         stateCreator.createCharacterState(DiveJumpState,player,"jump");
         var fsm:FSMControl = player.get(FSMControl);
         fsm.stateChange = new Signal();
         _routineHud = super.addChildGroup(new DivingRoutine(super.overlayContainer)) as DivingRoutine;
         _routines = new Vector.<Vector.<Vector.<int>>>();
         _routines[0] = new Vector.<Vector.<int>>();
         _routines[1] = new Vector.<Vector.<int>>();
         _routines[2] = new Vector.<Vector.<int>>();
         _routines[0][0] = new <int>[-1,-1];
         _routines[0][1] = new <int>[1,1];
         _routines[0][2] = new <int>[-1,1];
         _routines[0][3] = new <int>[1,-1];
         _routines[1][0] = new <int>[-1,-1,1];
         _routines[1][1] = new <int>[1,1,-1];
         _routines[1][2] = new <int>[-1,1,-1];
         _routines[1][3] = new <int>[1,-1,1];
         _routines[2][0] = new <int>[-1,1,1,-1];
         _routines[2][1] = new <int>[1,-1,-1,1];
         _routines[2][2] = new <int>[-1,1,-1,1];
         _routines[2][3] = new <int>[1,-1,1,-1];
         var clip:MovieClip = super._hitContainer["curve_mc"];
         _curveEntity = EntityUtils.createSpatialEntity(this,clip);
         displayCurve(false);
         clip.mouseChildren = false;
         clip.mouseEnabled = false;
         clip = super._hitContainer["star_mc"];
         _starEntity = EntityUtils.createSpatialEntity(this,clip);
         _starEntity.add(new Tween());
         displayStar(false);
         clip.mouseChildren = false;
         clip.mouseEnabled = false;
         setupSpectators();
         _spinSoundEntity = AudioUtils.createSoundEntity("_spinSoundEntity");
         _audio = new Audio();
         _spinSoundEntity.add(_audio);
         super.addEntity(_spinSoundEntity);
      }
      
      private function onLookApplied(entity:Entity = null) : void
      {
         super.ready.addOnce(onReady);
         super.loaded();
      }
      
      private function onReady(... args) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,resetGame));
      }
      
      private function resetGame() : void
      {
         _playerScore = 0;
         _difficultyLevel = 0;
         _round = 1;
         super.openInstructionsPopup();
      }
      
      override protected function onStartClicked() : void
      {
         super._practice = false;
         startRound();
      }
      
      override protected function onPracticeClicked() : void
      {
         super._practice = true;
         super.showExitBtn();
         startRound();
      }
      
      override protected function exitPractice() : void
      {
         super.shellApi.loadScene(Diving);
      }
      
      private function startRound() : void
      {
         _roundScore = 0;
         displayStar(false);
         displayCurve(false);
         CharUtils.lockControls(player,true,true);
         CharUtils.setDirection(player,true);
         CharUtils.setState(player,"stand");
         var spatial:Spatial = super.player.get(Spatial);
         if(spatial.y > super.sceneData.startPosition.y + 50)
         {
            CharUtils.position(player,super.sceneData.startPosition.x,super.sceneData.startPosition.y);
         }
         SceneUtil.setCameraTarget(this,super.player);
         _currentRoutine = ArrayUtils.getRandomElementVector(_routines[_difficultyLevel]) as Vector.<int>;
         _currentSpinIndex = 0;
         _currentSpinDirection = _currentRoutine[_currentSpinIndex];
         _routineHud.resetRoutine(_difficultyLevel,_currentRoutine);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,_routineHud.fadeIn));
         _routineHud.routineDisplayComplete.add(startDive);
      }
      
      public function startDive() : void
      {
         CharUtils.setState(player,"jump");
         Timeline(CharUtils.getTimeline(player)).handleLabel("enterCurl",startSpinCheck);
      }
      
      private function startSpinCheck() : void
      {
         CharUtils.lockControls(player,false,false);
         _routineHud.arrowComplete.add(onArrowComplete);
         _routineHud.setCurrentArrow(_currentSpinIndex);
         var fsm:FSMControl = player.get(FSMControl);
         fsm.stateChange.addOnce(onLand);
         var state:DiveJumpState = FSMControl(player.get(FSMControl)).getState("jump") as DiveJumpState;
         state.spinChanged.add(onSpinChange);
         onSpinChange(state.spinDirection);
      }
      
      public function onSpinChange(direction:int) : void
      {
         if(_currentSpinDirection == direction)
         {
            _routineHud.fillCurrentArrow(true);
            _audio.play("effects/fill_up_rotation.mp3");
         }
         else
         {
            _routineHud.fillCurrentArrow(false);
            _audio.stop("effects/fill_up_rotation.mp3");
         }
      }
      
      public function onArrowComplete() : void
      {
         _currentSpinIndex++;
         _roundScore += 5;
         _playerScore += 5;
         displayCurve(true,_currentSpinDirection);
         var state:DiveJumpState = FSMControl(player.get(FSMControl)).getState("jump") as DiveJumpState;
         _audio.stop("effects/fill_up_rotation.mp3");
         super.shellApi.triggerEvent("completeRotation" + _currentSpinIndex + "SFX");
         if(_currentSpinIndex < _currentRoutine.length)
         {
            _currentSpinDirection = _currentRoutine[_currentSpinIndex];
            _routineHud.setCurrentArrow(_currentSpinIndex);
            onSpinChange(state.spinDirection);
         }
         else
         {
            _routineHud.arrowComplete.remove(onArrowComplete);
            state.spinsComplete = true;
            state.spinChanged.remove(onSpinChange);
         }
      }
      
      private function displayCurve(isVisible:Boolean = true, direction:int = 0) : void
      {
         var display:Display = _curveEntity.get(Display);
         if(isVisible)
         {
            EntityUtils.followTarget(_curveEntity,super.player);
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,Command.create(displayCurve,false)));
            display.visible = true;
            if(direction == 1)
            {
               MovieClip(display.displayObject).gotoAndStop("spinRight");
            }
            else if(direction == -1)
            {
               MovieClip(display.displayObject).gotoAndStop("spinLeft");
            }
         }
         else
         {
            display.visible = false;
            MovieClip(display.displayObject).stop();
            EntityUtils.stopFollowTarget(_curveEntity);
         }
      }
      
      private function displayStar(isVisible:Boolean = true, score:Number = NaN) : void
      {
         var display:Display = _starEntity.get(Display);
         var spatial:Spatial = _starEntity.get(Spatial);
         if(isVisible)
         {
            spatial.scale = 0.1;
            display.alpha = 1;
            Tween(_starEntity.get(Tween)).to(spatial,0.5,{
               "scale":1,
               "ease":Back.easeOut
            });
            display.visible = true;
            if(!isNaN(score))
            {
               MovieClip(display.displayObject).gotoAndStop("score_" + score);
            }
         }
         else
         {
            display.visible = false;
            MovieClip(display.displayObject).stop();
         }
      }
      
      private function exitStar() : void
      {
         var display:Display = _starEntity.get(Display);
         var spatial:Spatial = _starEntity.get(Spatial);
         Tween(_starEntity.get(Tween)).to(spatial,0.25,{
            "scale":0.1,
            "ease":Back.easeIn
         });
         Tween(_starEntity.get(Tween)).to(display,0.25,{
            "alpha":0,
            "ease":Back.easeIn
         });
      }
      
      private function onLand(stateType:String, entity:Entity) : void
      {
         Motion(player.get(Motion)).velocity.y = 800;
         CharUtils.lockControls(player,true,true);
         displayCurve(false);
         _routineHud.fillCurrentArrow(false);
         _routineHud.fadeOut();
         var playerSpatial:Spatial = super.player.get(Spatial);
         var splashEmitter:Splash = new Splash();
         EmitterCreator.create(this,super._hitContainer,splashEmitter,playerSpatial.x,playerSpatial.y);
         splashEmitter.init();
         var fsm:FSMControl = player.get(FSMControl);
         var inDivePose:Boolean = Boolean(DiveJumpState(fsm.getState("jump")).isDivePose);
         if(inDivePose)
         {
            super.shellApi.triggerEvent("goodDiveSFX");
         }
         else
         {
            super.shellApi.triggerEvent("cannonBallSFX");
         }
         if(_roundScore > 0)
         {
            displayStar(true,_roundScore);
         }
         if(_roundScore == (_difficultyLevel + 2) * 5 && inDivePose)
         {
            _difficultyLevel++;
            SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,Command.create(playEmotion,true)));
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,Command.create(playEmotion,false)));
         }
      }
      
      private function playEmotion(isSuccess:Boolean) : void
      {
         if(isSuccess)
         {
            CharUtils.setAnim(player,Score);
         }
         else
         {
            CharUtils.setAnim(player,Stomp);
         }
         exitStar();
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,onRoundComplete));
      }
      
      private function onRoundComplete() : void
      {
         _round++;
         if(_practice)
         {
            resetGame();
            return;
         }
         if(_round <= 3)
         {
            startRound();
            return;
         }
         var pop:Poptropolis = new Poptropolis(shellApi,dataLoaded);
         var curMatch:MatchType = Matches.getMatchType(1);
         pop.onResultsDone.addOnce(Command.create(onResultsDone,curMatch.eventName));
         pop.setup();
      }
      
      public function dataLoaded(pop:Poptropolis) : void
      {
         pop.reportScore(1,_playerScore,false);
      }
      
      override protected function setupSpectators() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var skin:int = 0;
         var integer:int = 0;
         var emotion:String = null;
         var spectator:Entity = null;
         var emotions:Array = ["cheer","ooh","angry","sad","clap"];
         for(i = 1; i <= 5; )
         {
            clip = this._hitContainer["crowd" + i];
            clip.gotoAndStop(1);
            skin = Utils.randInRange(1,3);
            integer = Utils.randInRange(0,emotions.length - 1);
            emotion = emotions[integer];
            clip["head"]["expression"].gotoAndStop(integer + 1);
            clip["body"]["shirt"].gotoAndStop(Utils.randInRange(1,5));
            clip["hair"].gotoAndStop(Utils.randInRange(1,5));
            clip["feet"].gotoAndStop(skin);
            clip["hand1"].gotoAndStop(skin);
            clip["hand2"].gotoAndStop(skin);
            clip["head"]["head"].gotoAndStop(skin);
            clip["head"]["expression"]["eyeLids"].gotoAndStop(skin);
            spectator = TimelineUtils.convertClip(clip,this);
            changeExpression(spectator,emotions,skin);
            i++;
         }
      }
   }
}

