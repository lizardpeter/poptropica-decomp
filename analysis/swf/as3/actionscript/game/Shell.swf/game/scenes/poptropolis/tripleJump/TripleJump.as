package game.scenes.poptropolis.tripleJump
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.getTimer;
   import game.components.entity.Sleep;
   import game.components.entity.character.Skin;
   import game.components.input.Input;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.poptropolis.LongJumpLand;
   import game.data.animation.entity.character.poptropolis.LongJumpRun;
   import game.data.character.LookData;
   import game.scenes.poptropolis.common.PoptropolisScene;
   import game.scenes.poptropolis.common.StateString;
   import game.scenes.poptropolis.shared.Poptropolis;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TribeUtils;
   
   public class TripleJump extends PoptropolisScene
   {
      
      private static const RUN_ACCEL:Number = 1300;
      
      public static const GROUND_Y:Number = 746;
      
      public static const FALL_MAX_Y:Number = 950;
      
      public static const ZERO_METERS_X:Number = 3500;
      
      public static const ACCEL_X_AFTER_FOUL:Number = -500;
      
      public static const DEBUG_SHOW_PLAYER_DOTS:Boolean = false;
      
      public static var JUMP_ACCELS:Array = [{
         "velY":-500,
         "accelY":1400
      },{
         "velY":-500,
         "accelY":1400
      },{
         "velY":-900,
         "accelY":1100
      }];
      
      public var _interaction:Interaction;
      
      private var _jumping:Boolean;
      
      private var _initPlayerX:Number;
      
      private var _initPlayerY:Number;
      
      private var _charControlSystem:TripleJumpCharControlSystem;
      
      private var _hud:TripleJumpHud;
      
      private var _hopNum:int;
      
      private var _attemptNum:int;
      
      private var _bestScore:Number;
      
      private var _input:Input;
      
      public function TripleJump()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/tripleJump/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.shellApi.defaultCursor = "target";
         _playerDummy = super.getEntityById("playerDummy");
         var playerLook:LookData = SkinUtils.getLook(super.player);
         super.applyTribalLook(playerLook,TribeUtils.getTribeOfPlayer(super.shellApi));
         _playerDummy.get(Skin).applyLook(playerLook);
         addMotion(_playerDummy);
         _initPlayerX = _playerDummy.get(Spatial).x;
         _initPlayerY = _playerDummy.get(Spatial).y;
         var inputEntity:Entity = shellApi.inputEntity;
         _input = inputEntity.get(Input) as Input;
         _charControlSystem = new TripleJumpCharControlSystem();
         _charControlSystem.init(_playerDummy,this);
         _charControlSystem.hopComplete.add(onHopComplete);
         _charControlSystem.fallStarted.add(onFallStarted);
         _charControlSystem.fallComplete.add(onFallComplete);
         _charControlSystem.foul.add(onFoul);
         var holes:Array = [[1540,1780],[2230,2480],[2851,3220]];
         _charControlSystem.holes = holes;
         _playerDummy.add(new StateString("startingLine"));
         _hud = super.addChildGroup(new TripleJumpHud(super.overlayContainer)) as TripleJumpHud;
         _hud.resultDisplayComplete.add(onResultDisplayComplete);
         _hud.exitPracticeClicked.add(onExitPracticeClicked);
         _hud.ready.addOnce(initHud);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,onSceneAnimateInComplete));
         super.removeEntity(super.player);
         var sleep:Sleep = _playerDummy.get(Sleep);
         sleep.ignoreOffscreenSleep = true;
         sleep.sleeping = false;
         setupSpectators();
         var _debugEntity:Entity = new Entity();
         _debugEntity.add(new Display(super._hitContainer["mcDebug"]));
         _debugEntity.add(new Spatial(0,0));
         this.addEntity(_debugEntity);
      }
      
      private function onSceneAnimateInComplete() : void
      {
         openInstructionsPopup();
         SceneUtil.setCameraTarget(this,_playerDummy);
      }
      
      private function initHud(hud:TripleJumpHud) : void
      {
         _hud.setMode("clear");
         debugClip = _hud.debugClip;
      }
      
      override protected function onStartClicked() : void
      {
         setPracticeMode(false);
         _attemptNum = 1;
         _bestScore = 0;
         setupJump();
      }
      
      private function onExitPracticeClicked() : void
      {
         _hud.clear();
         openInstructionsPopup();
         stopEntityMotion(_playerDummy);
      }
      
      override protected function onPracticeClicked() : void
      {
         setPracticeMode(true);
         setupJump();
      }
      
      private function setPracticeMode(b:Boolean) : void
      {
         _practice = b;
         if(!_practice)
         {
            _hud.setMode("race");
         }
         else
         {
            _hud.setMode("practice");
         }
      }
      
      private function onMouseDown(input:Input) : void
      {
         var st:String = _playerDummy.get(StateString).state;
         switch(st)
         {
            case "prerun":
               startRun();
               break;
            case "runAfterHop":
               if(_hopNum < 3)
               {
                  _charControlSystem.jump(_playerDummy,_hopNum);
                  trace("[TripleJump]------------ player.y:" + _playerDummy.get(Spatial).y);
                  playSoundEffect("jump_from_gravel_01");
                  _hopNum++;
               }
               break;
            case "jumping":
               _lastMouseDownTime = getTimer();
         }
      }
      
      private function onMouseUp(input:Input) : void
      {
         trace("[TripleJump] onMouseUp. state:" + _playerDummy.get(StateString).state);
         var st:String = _playerDummy.get(StateString).state;
         var _loc3_:String = st;
         if("running" === _loc3_)
         {
            if(_hopNum < 3)
            {
               _charControlSystem.jump(_playerDummy,_hopNum);
               trace("[TripleJump]------------ player.y:" + _playerDummy.get(Spatial).y);
               playSoundEffect("jump_from_gravel_01");
               _hopNum++;
            }
         }
      }
      
      private function startRun() : void
      {
         trace("[TripleJump] run! player.x:" + _playerDummy.get(Spatial).x);
         CharUtils.setAnim(_playerDummy,LongJumpRun);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.6,1,setPlayerInMotion));
      }
      
      private function setPlayerInMotion() : void
      {
         var m:Motion = null;
         m = _playerDummy.get(Motion) as Motion;
         m.acceleration.x = 1300;
         _playerDummy.get(StateString).state = "running";
         super.addSystem(_charControlSystem,58);
      }
      
      private function setupJump() : void
      {
         trace("[TripleJump] setupJump");
         _hopNum = 0;
         CharUtils.setAnim(_playerDummy,Stand);
         var sp:Spatial = _playerDummy.get(Spatial);
         sp.x = _initPlayerX;
         sp.y = _initPlayerY;
         _playerDummy.get(StateString).state = "prerun";
         stopPlayer();
         if(!_practice)
         {
            _hud.setAttemptNum(_attemptNum);
         }
         _input.inputDown.add(onMouseDown);
         _input.inputUp.add(onMouseUp);
         trace("[TripleJump] setupJump: player.y:" + _playerDummy.get(Spatial).y + "  _initPlayerY:" + _initPlayerY);
         _lastMouseDownTime = 0;
      }
      
      private function stopPlayer() : void
      {
         var m:Motion = _playerDummy.get(Motion);
         m.acceleration.x = m.acceleration.y = 0;
         m.velocity.x = m.velocity.y = 0;
      }
      
      private function onHopComplete() : void
      {
         CharUtils.setAnim(_playerDummy,LongJumpLand);
         playSoundEffect("light_gritty_push_01");
         if(_hopNum < 3)
         {
            _playerDummy.get(StateString).state = "runAfterHop";
            if(_lastMouseDownTime != 0)
            {
               if(getTimer() - _lastMouseDownTime < 200)
               {
                  _lastMouseDownTime = 0;
               }
            }
         }
         else
         {
            attemptComplete();
         }
      }
      
      private function attemptComplete() : void
      {
         CharUtils.setAnim(_playerDummy,LongJumpLand);
         var motion:Motion = _playerDummy.get(Motion);
         stopAndStand();
         SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,stopAndStand));
         _playerDummy.get(StateString).state = "jumpComplete";
         var sp:Spatial = _playerDummy.get(Spatial);
         trace("[TripleJump] jump complete!!!!!!!!!!!");
         var x1:Number = 3248;
         var y1:Number = 30;
         var x2:Number = 4565;
         var y2:Number = 120;
         var m:Number = (y2 - y1) / (x2 - x1);
         var b:Number = y2 - m * x2;
         var score:Number = sp.x * m + b + 6;
         score = Math.round(score * 100) / 100;
         if(score > _bestScore)
         {
            playSoundEffect("achievement_01");
         }
         _bestScore = Math.max(score,_bestScore);
         if(!_practice)
         {
            if(score > _bestScore)
            {
               playSoundEffect("achievement_01");
            }
            _bestScore = Math.max(score,_bestScore);
            _hud.showResult(score,_bestScore,_attemptNum == 1);
         }
         else
         {
            _hud.showPracticeResult(score);
         }
         _input.inputDown.remove(onMouseDown);
         _input.inputUp.remove(onMouseUp);
         if(score > 0)
         {
            AudioUtils.play(this,"effects/CrowdCheer_01.mp3");
         }
         var mc:MovieClip = super._hitContainer["mcDebug"];
         mc.scaleX = 0.3;
         mc.scaleY = 0.3;
      }
      
      private function onFoul() : void
      {
         _playerDummy.get(StateString).state = "foul";
         _hud.showFoul();
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,checkNextJump));
      }
      
      private function onFallComplete() : void
      {
         _hud.showFell();
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,checkNextJump));
         stopPlayer();
      }
      
      private function onFallStarted() : void
      {
         playSoundEffect("trip_01");
      }
      
      private function onResultDisplayComplete() : void
      {
         checkNextJump();
      }
      
      private function checkNextJump() : void
      {
         var pop:Poptropolis = null;
         if(_practice)
         {
            _hud.setMode("clear");
            openInstructionsPopup();
         }
         else if(_attemptNum == 3)
         {
            pop = new Poptropolis(this.shellApi,this.reportResults);
            pop.setup();
         }
         else
         {
            _attemptNum++;
            setupJump();
         }
      }
      
      private function reportResults(gameInfo:Poptropolis) : void
      {
         gameInfo.reportScore(8,_bestScore,true);
      }
   }
}

