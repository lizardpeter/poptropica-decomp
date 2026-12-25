package game.scenes.hub.skydive
{
   import ash.core.Entity;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.SFSUser;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.entities.variables.UserVariable;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Parent;
   import game.components.entity.Sleep;
   import game.components.input.Input;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Stand;
   import game.data.character.CharacterData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.scene.template.AudioGroup;
   import game.scene.template.CameraGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.GameScene;
   import game.scenes.hub.arcade.Arcade;
   import game.scenes.hub.town.Town;
   import game.ui.elements.ConfirmationDialogBox;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayPositionUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Skydive extends GameScene
   {
      
      private static const MIN_PLAYERS:int = 2;
      
      private static const PLAY_GAME:String = "playSkydive";
      
      private static const CHUTE_DEPLOY_WAIT:Number = 0.2;
      
      private var _playersFinished:int = 0;
      
      private var _playerId:int;
      
      private var _playerEntities:Vector.<Entity> = new Vector.<Entity>();
      
      private var _totalPlayersInQueue:int = 0;
      
      private var _host:Boolean = false;
      
      private var _countdownSet:Boolean = false;
      
      private var _gameStarted:Boolean = false;
      
      private var _readyToJump:Boolean = false;
      
      private var _roundComplete:Boolean = false;
      
      private var _parachuteContainer:Sprite;
      
      private var _waitingDisplay:MovieClip;
      
      private var _opponentId:int;
      
      private var _roundResult:String;
      
      private var _setLocalPlayerStateInstantly:Boolean = true;
      
      private var _clientStates:Array = ["crash","land","win","lose"];
      
      private var _sfsGroup:SmartFoxGroup;
      
      private var _playerLeftTimer:TimedEvent;
      
      private var _resultTimer:TimedEvent;
      
      public function Skydive()
      {
         super();
      }
      
      public function setup() : void
      {
         var smartFoxGroup:SmartFoxGroup = new SmartFoxGroup();
         smartFoxGroup.setupGroup(this);
         smartFoxGroup.extensionResponse.add(onExtensionResponse);
         smartFoxGroup.roomJoined.add(onRoomJoin);
         smartFoxGroup.userEntered.add(onUserEnter);
         smartFoxGroup.userExitted.add(onUserExit);
         smartFoxGroup.startGame.add(handleStartGame);
         shellApi.smartFoxManager.idleMe();
         shellApi.smartFoxManager.adminMessage.add(onAdminMessage);
         smartFoxGroup.connectionLost.addOnce(onDisconnect);
         super.addSystem(new SkydiveSystem());
         var characterGroup:CharacterGroup = new CharacterGroup();
         characterGroup.setupGroup(this,super.hitContainer);
         setupInput();
         setupCountdown();
         _parachuteContainer = new Sprite();
         super.hitContainer.addChild(_parachuteContainer);
         showStart();
      }
      
      private function connect() : void
      {
         var smartFoxGroup:SmartFoxGroup = super.getGroupById(SmartFoxGroup.GROUP_ID) as SmartFoxGroup;
         smartFoxGroup.gameConnect("playSkydive");
      }
      
      private function handleStartGame(event:SFSEvent) : void
      {
         startGame();
      }
      
      private function startGame() : void
      {
         _totalPlayersInQueue = 0;
         if(_waitingDisplay)
         {
            super.overlayContainer.removeChild(_waitingDisplay);
            _waitingDisplay = null;
         }
         shellApi.track("SFSGamePlayed","SkyDive");
         _gameStarted = true;
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,showCountdown));
      }
      
      public function onExtensionResponse(evt:SFSEvent) : void
      {
         var newState:String = null;
         var playerId:int = 0;
         var entity:Entity = null;
         var playerState:PlayerState = null;
         var params:ISFSObject = evt.params.params;
         var cmd:String = evt.params.cmd;
         switch(cmd)
         {
            case "changePlayerState":
               newState = params.getUtfString("newState");
               playerId = params.getInt("playerId");
               entity = super.getEntityById(playerId.toString());
               playerState = entity.get(PlayerState);
               if(playerState.state != newState && playerId != _playerId)
               {
                  if(newState == "deployChute")
                  {
                     SceneUtil.addTimedEvent(this,new TimedEvent(0.2,1,Command.create(chuteOpened,playerId)));
                  }
                  playerState.state = newState;
                  checkForRoundResult(playerId,newState);
                  if(newState == "start")
                  {
                     if(_playerId != playerId)
                     {
                     }
                     _totalPlayersInQueue++;
                     if(_totalPlayersInQueue >= 2)
                     {
                        startGame();
                     }
                  }
               }
               break;
            case "countdownSet":
               finishCountdown();
               break;
            case "gameEnded":
               if(!_roundComplete && _gameStarted)
               {
                  _roundComplete = true;
                  _playerLeftTimer = SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(showResultPopup,"playerLeft")));
               }
         }
      }
      
      private function checkForRoundResult(playerId:int, newState:String) : void
      {
         if(newState == "win" || newState == "lose" || newState == "false_start")
         {
            _playersFinished++;
         }
         if(newState == "win")
         {
            if(playerId == _playerId)
            {
               updateRoundResult("win");
            }
            else
            {
               updateRoundResult("lose");
            }
         }
         else if(newState == "lose")
         {
            if(playerId == _playerId)
            {
               updateRoundResult("lose");
            }
         }
         else if(newState == "false_start")
         {
            loadFalseStart(playerId);
            if(playerId == _playerId)
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(1,1,switchCamera));
               updateRoundResult("lose");
            }
         }
         if(_roundResult != null && !_roundComplete && _playersFinished >= 2)
         {
            _roundComplete = true;
            _resultTimer = SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(showResultPopup,_roundResult)));
         }
      }
      
      private function updateRoundResult(result:String) : void
      {
         if(_roundResult == null)
         {
            _roundResult = result;
         }
      }
      
      protected function onRoomJoin(users:Array) : void
      {
         var userVar:UserVariable = null;
         var look:String = null;
         var smartFoxGroup:SmartFoxGroup = super.getGroupById(SmartFoxGroup.GROUP_ID) as SmartFoxGroup;
         var localUser:User = smartFoxGroup.smartFox.mySelf;
         _playerId = localUser.id;
         for each(var user:SFSUser in users)
         {
            if(super.getEntityById(user.playerId) == null)
            {
               userVar = user.getVariable("char_look");
               if(userVar != null)
               {
                  look = userVar.getStringValue();
                  playerJoined(user.id,look);
               }
            }
         }
      }
      
      protected function onUserEnter(user:User) : void
      {
         var userVar:UserVariable = null;
         var look:String = null;
         if(super.getEntityById(user.playerId) == null)
         {
            userVar = user.getVariable("char_look");
            if(userVar != null)
            {
               look = userVar.getStringValue();
               playerJoined(user.id,look);
            }
         }
      }
      
      protected function onUserExit(user:User) : void
      {
         playerLeft(user.id);
      }
      
      private function showResultPopup(result:String) : void
      {
         var resultText:String = null;
         var popup:Result = null;
         if(super.getGroupById("resultPopup") == null)
         {
            resultText = "You Lose!";
            if(result == "win")
            {
               resultText = "You Win!";
               AudioUtils.play(this,"effects/crowd_cheer_01.mp3");
            }
            else if(result == "playerLeft")
            {
               resultText = "Player Left!";
               AudioUtils.play(this,"effects/crowd_disgusted_oh_01.mp3");
            }
            else
            {
               AudioUtils.play(this,"effects/crowd_disgusted_oh_01.mp3");
            }
            popup = super.addChildGroup(new Result(resultText,super.overlayContainer)) as Result;
            popup.id = "resultPopup";
            popup.playAgainClicked.add(onPlayAgainClicked);
         }
      }
      
      private function playerJoined(playerId:int, lookString:String) : void
      {
         var cameraGroup:CameraGroup = null;
         var local:Boolean = _playerId == playerId;
         var converter:LookConverter = new LookConverter();
         var look:LookData = converter.lookDataFromLookString(lookString);
         var x:Number = super.sceneData.startPosition.x;
         var y:Number = super.sceneData.startPosition.y;
         var charData:CharacterData = new CharacterData();
         x += _totalPlayersInQueue * 230;
         charData.id = playerId.toString();
         charData.type = "npc";
         charData.variant = "human";
         charData.look = look;
         charData.position.x = x;
         charData.position.y = y;
         charData.direction = "right";
         if(_totalPlayersInQueue > 0)
         {
            charData.direction = "left";
         }
         charData.event = "default";
         var characterGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         var entity:Entity = characterGroup.createDummyFromData(charData,super.hitContainer,this,characterLoaded);
         var motion:Motion = new Motion();
         motion.maxVelocity = new Point(0,700);
         entity.add(motion);
         var playerState:PlayerState = new PlayerState();
         playerState.local = local;
         entity.add(playerState);
         playerState.stageChangeRequested.add(changePlayerState);
         var motionBounds:MotionBounds = new MotionBounds();
         entity.add(motionBounds);
         motionBounds.box = super.sceneData.bounds;
         entity.add(new AudioRange(500));
         loadParachute(entity);
         _playerEntities.push(entity);
         if(local)
         {
            cameraGroup = super.getGroupById("cameraGroup") as CameraGroup;
            cameraGroup.setTarget(entity.get(Spatial),true);
            if(_totalPlayersInQueue == 0)
            {
               _host = true;
            }
         }
         else
         {
            _opponentId = playerId;
         }
         _totalPlayersInQueue++;
      }
      
      private function playerLeft(playerId:int) : void
      {
         var entity:Entity = super.getEntityById(playerId);
         if(entity != null)
         {
            super.removeEntity(entity);
         }
         checkForRoundResult(playerId,"lose");
      }
      
      private function loadParachute(parent:Entity) : void
      {
         var entity:Entity = new Entity();
         super.addEntity(entity);
         EntityUtils.addParentChild(entity,parent);
         EntityUtils.loadAndSetToDisplay(_parachuteContainer,super.groupPrefix + "parachute.swf",entity,this,parachuteLoaded);
         EntityUtils.followTarget(entity,parent,0.8);
      }
      
      private function loadFalseStart(id:int) : void
      {
         var parent:Entity = super.getEntityById(id);
         var entity:Entity = new Entity();
         super.addEntity(entity);
         EntityUtils.addParentChild(entity,parent);
         EntityUtils.loadAndSetToDisplay(super.hitContainer,super.groupPrefix + "falseStart.swf",entity,this,falseStartLoaded);
         EntityUtils.followTarget(entity,parent,0.8);
      }
      
      private function parachuteLoaded(display:MovieClip, entity:Entity) : void
      {
         Spatial(entity.get(Spatial)).scale = 1.75;
         TimelineUtils.convertClip(display.parachute,this,entity,null,false);
         var parent:Parent = entity.get(Parent);
         var parachute:Parachute = parent.parent.get(Parachute);
         if(parachute == null)
         {
            parachute = new Parachute(entity);
            parent.parent.add(parachute);
         }
         else
         {
            parachute.entity = entity;
         }
      }
      
      private function falseStartLoaded(display:MovieClip, entity:Entity) : void
      {
         entity.add(new Id("falseStart"));
      }
      
      private function showCountdown() : void
      {
         var countdown:Entity = super.getEntityById("countdown");
         Display(countdown.get(Display)).visible = true;
         var timeline:Timeline = countdown.get(Timeline);
         timeline.labelReached.add(countdownLabelReached);
         timeline.play();
      }
      
      private function countdownLabelReached(label:String) : void
      {
         var countdown:Entity = null;
         var timeline:Timeline = null;
         var smartFoxGroup:SmartFoxGroup = null;
         if(label == "set" && !_countdownSet)
         {
            if(shellApi.smartFoxManager.isInRoom)
            {
               countdown = super.getEntityById("countdown");
               timeline = countdown.get(Timeline);
               timeline.gotoAndStop("set");
               timeline.labelReached.removeAll();
               _countdownSet = true;
               smartFoxGroup = super.getGroupById(SmartFoxGroup.GROUP_ID) as SmartFoxGroup;
               smartFoxGroup.smartFox.send(new ExtensionRequest("countdownSet",null,smartFoxGroup.smartFox.lastJoinedRoom));
            }
         }
         else if(label == "showReady")
         {
            AudioUtils.play(this,"effects/ping_05.mp3");
         }
         else if(label == "showSet")
         {
            AudioUtils.play(this,"effects/ping_05.mp3");
         }
      }
      
      private function finishCountdown() : void
      {
         var countdown:Entity = super.getEntityById("countdown");
         var timeline:Timeline = countdown.get(Timeline);
         timeline.gotoAndPlay("go");
         AudioUtils.play(this,"effects/buzzer_02.mp3");
         _readyToJump = true;
      }
      
      private function setupInput() : void
      {
         var inputEntity:Entity = shellApi.inputEntity;
         var input:Input = inputEntity.get(Input) as Input;
         input.inputDown.add(handleDown);
      }
      
      private function handleDown(input:Input) : void
      {
         var entity:Entity = null;
         var playerState:PlayerState = null;
         var currentState:String = null;
         var newState:String = null;
         if(_gameStarted)
         {
            entity = super.getEntityById(_playerId);
            playerState = entity.get(PlayerState);
            currentState = playerState.state;
            newState = currentState;
            if(!_readyToJump)
            {
               newState = "false_start";
            }
            else
            {
               switch(currentState)
               {
                  case "start":
                     newState = "fall";
                     break;
                  case "fall":
                     if(playerState.state == "fall")
                     {
                        newState = "deployChute";
                        SceneUtil.addTimedEvent(this,new TimedEvent(0.2,1,Command.create(chuteOpened,_playerId)));
                     }
               }
            }
            if(newState != currentState)
            {
               changePlayerState(newState);
            }
         }
      }
      
      private function chuteOpened($playerID:int) : void
      {
         var playerState:PlayerState = null;
         var currentState:String = null;
         var entity:Entity = super.getEntityById($playerID);
         if(entity)
         {
            playerState = entity.get(PlayerState);
            currentState = playerState.state;
            if(currentState == "deployChute")
            {
               changePlayerState("float",$playerID);
            }
         }
      }
      
      private function switchCamera(opponent:Boolean = true) : void
      {
         var cameraGroup:CameraGroup = null;
         var id:int = _playerId;
         if(opponent)
         {
            id = _opponentId;
         }
         var entity:Entity = super.getEntityById(id);
         if(entity)
         {
            cameraGroup = super.getGroupById("cameraGroup") as CameraGroup;
            cameraGroup.setTarget(entity.get(Spatial),true);
         }
      }
      
      private function changePlayerState(newState:String, id:Number = NaN) : void
      {
         var sfso:SFSObject = null;
         var smartFoxGroup:SmartFoxGroup = null;
         if(isNaN(id))
         {
            id = _playerId;
         }
         var clientState:Boolean = false;
         var entity:Entity = super.getEntityById(id);
         var playerState:PlayerState = entity.get(PlayerState);
         if(_setLocalPlayerStateInstantly && id == _playerId || _clientStates.indexOf(newState) > -1)
         {
            if(playerState.state != newState && newState != "start")
            {
               playerState.state = newState;
               checkForRoundResult(id,newState);
            }
         }
         if(playerState.state != "land" && playerState.state != "crash" && playerState.state != "float")
         {
            if(shellApi.smartFoxManager.isInRoom)
            {
               sfso = new SFSObject();
               sfso.putInt("playerId",id);
               sfso.putUtfString("newState",newState);
               smartFoxGroup = super.getGroupById(SmartFoxGroup.GROUP_ID) as SmartFoxGroup;
               smartFoxGroup.smartFox.send(new ExtensionRequest("changePlayerState",sfso,smartFoxGroup.smartFox.lastJoinedRoom));
            }
         }
      }
      
      override public function loaded() : void
      {
         setup();
         super.loaded();
      }
      
      private function setupCountdown() : void
      {
         var countdown:Entity = TimelineUtils.convertClip(super.hitContainer["countdown"],this,null,null,false);
         countdown.add(new Id("countdown"));
         countdown.add(new Display(super.hitContainer["countdown"]));
         Display(countdown.get(Display)).visible = false;
      }
      
      private function showStart() : void
      {
         var popup:Start = super.addChildGroup(new Start(super.overlayContainer)) as Start;
         popup.id = "startPopup";
         popup.startClicked.add(onStartClicked);
      }
      
      private function onStartClicked() : void
      {
         ButtonCreator.loadCloseButton(this,super.overlayContainer,backToArcade);
         var popup:Start = super.getGroupById("startPopup") as Start;
         popup.close();
         super.loadFile("waiting.swf",waitingLoaded);
      }
      
      private function resetPlayer(id:int) : void
      {
         trace("reset player:" + id);
         var entity:Entity = super.getEntityById(id);
         MotionUtils.zeroMotion(entity);
         CharUtils.setAnim(entity,Stand);
         var parachute:Parachute = entity.get(Parachute);
         if(parachute.entity)
         {
            super.removeEntity(parachute.entity);
         }
         loadParachute(entity);
         Spatial(entity.get(Spatial)).y = super.sceneData.startPosition.y;
         var falseStart:Entity = super.getEntityById("falseStart",super.getEntityById(id));
         if(falseStart)
         {
            super.removeEntity(falseStart);
         }
      }
      
      private function resetGame() : void
      {
         if(_playerLeftTimer)
         {
            _playerLeftTimer.stop();
            _playerLeftTimer = null;
         }
         if(_resultTimer)
         {
            _resultTimer.stop();
            _resultTimer = null;
         }
         var countdown:Entity = super.getEntityById("countdown");
         var timeline:Timeline = countdown.get(Timeline);
         timeline.gotoAndStop(0);
         for each(var entity:Entity in _playerEntities)
         {
            this.removeEntity(entity);
         }
         var x:Number = super.sceneData.startPosition.x;
         var y:Number = super.sceneData.startPosition.y;
         var cameraGroup:CameraGroup = super.getGroupById("cameraGroup") as CameraGroup;
         cameraGroup.setTarget(new Spatial(x,y),true);
         _gameStarted = false;
         _readyToJump = false;
         _countdownSet = false;
         _roundComplete = false;
         _playersFinished = 0;
         _roundResult = null;
         _totalPlayersInQueue = 0;
      }
      
      private function backToArcade(... args) : void
      {
         super.shellApi.loadScene(Arcade);
      }
      
      private function onPlayAgainClicked() : void
      {
         resetGame();
         var popup:Result = super.getGroupById("resultPopup") as Result;
         popup.close();
         switchCamera(false);
         if(_totalPlayersInQueue == 0)
         {
            super.loadFile("waiting.swf",waitingLoaded);
         }
      }
      
      private function waitingLoaded(display:MovieClip) : void
      {
         if(!_gameStarted)
         {
            _waitingDisplay = super.overlayContainer.addChild(display) as MovieClip;
            DisplayPositionUtils.centerWithinDimensions(_waitingDisplay,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
            connect();
         }
      }
      
      private function characterLoaded(entity:Entity) : void
      {
         Sleep(entity.get(Sleep)).sleeping = false;
         Sleep(entity.get(Sleep)).ignoreOffscreenSleep = true;
         CharUtils.setAnim(entity,Stand);
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(entity,"player");
         var spatial:Spatial = entity.get(Spatial);
         spatial.y = super.sceneData.startPosition.y;
      }
      
      private function onDisconnect(... p) : void
      {
         var dialogBox:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,"Disconnected from server!",leaveArcade)) as ConfirmationDialogBox;
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = true;
         dialogBox.init(this.overlayContainer);
      }
      
      private function leaveArcade() : void
      {
         shellApi.loadScene(Town,4720,880);
      }
      
      override public function destroy() : void
      {
         sfsReset();
         super.destroy();
      }
      
      public function sfsReset() : void
      {
         shellApi.smartFoxManager.idleMe(false);
         shellApi.smartFoxManager.adminMessage.remove(onAdminMessage);
      }
      
      protected function onAdminMessage($message:String) : void
      {
         var dialogBox:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,$message)) as ConfirmationDialogBox;
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = true;
         dialogBox.init(this.overlayContainer);
      }
   }
}

