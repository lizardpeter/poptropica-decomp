package game.scenes.hub.balloons
{
   import ash.core.Entity;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.Room;
   import com.smartfoxserver.v2.entities.SFSUser;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.variables.UserVariable;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import com.smartfoxserver.v2.requests.LeaveRoomRequest;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.systems.MotionSystem;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.components.animation.FSMControl;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.character.Skin;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Cry;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Laugh;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stand;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.scene.SceneParser;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.GameScene;
   import game.scenes.hub.arcade.Arcade;
   import game.scenes.hub.balloons.components.BalloonsGrid;
   import game.scenes.hub.town.Town;
   import game.systems.input.InteractionSystem;
   import game.systems.specialAbility.SpecialAbilityControlSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Balloons extends GameScene
   {
      
      public static const GRID_ID:String = "grid";
      
      public static const PUMPS_ID:String = "pumps";
      
      public static const TXT_LAUNCH_ID:String = "launchTxt";
      
      public static const TXT_WAIT_ID:String = "waitTxt";
      
      private const CMD_PLAYER_READY:String = "PR";
      
      private var _balloonRed:Entity;
      
      private var _balloonBlue:Entity;
      
      private var _opponentAvatar:Entity;
      
      private var _pumps:Entity;
      
      private var _pump1:Entity;
      
      private var _pump2:Entity;
      
      private var _pump3:Entity;
      
      private var _pump4:Entity;
      
      private var _pump5:Entity;
      
      private var _grid:Entity;
      
      private var _sky:Entity;
      
      private var _ground:Entity;
      
      private var _exitButton:Entity;
      
      private var _status:Entity;
      
      private var _menuBG:Entity;
      
      private var _title:Entity;
      
      private var _instructions:Entity;
      
      private var _playButton:Entity;
      
      private var _startButton:Entity;
      
      private var _playAgainButton:Entity;
      
      private var _launchTxt:Entity;
      
      private var _waitTxt:Entity;
      
      private var _whoWon:int;
      
      public function Balloons()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/balloons/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      protected function loadAssets() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(super.sceneData.assets);
      }
      
      override public function destroy() : void
      {
         sfsReset();
         super.destroy();
      }
      
      public function sfsReset() : void
      {
         if(shellApi.smartFox.lastJoinedRoom != null)
         {
            shellApi.smartFox.send(new LeaveRoomRequest(shellApi.smartFox.lastJoinedRoom));
         }
         shellApi.smartFoxManager.idleMe(false);
         shellApi.smartFoxManager.adminMessage.remove(onAdminMessage);
         shellApi.smartFox.removeEventListener("roomJoin",onSFSRoomJoin);
         shellApi.smartFox.removeEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSUserExit);
         shellApi.smartFox.removeEventListener("connectionLost",onSFSDisconnect);
         shellApi.smartFox.removeEventListener("extensionResponse",onSFSExtension);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addBaseSystems();
         _hitContainer = Display(super.getEntityById("interactive").get(Display)).displayObject;
         Spatial(shellApi.player.get(Spatial)).y = shellApi.camera.viewportHeight + 200;
         SceneUtil.setCameraPoint(this,shellApi.camera.viewportWidth / 2,shellApi.camera.viewportHeight / 2,true);
         setupUI();
         shellApi.smartFox.addEventListener("roomJoin",onSFSRoomJoin);
         shellApi.smartFox.addEventListener("connectionLost",onSFSDisconnect);
         shellApi.smartFox.addEventListener("extensionResponse",onSFSExtension);
         shellApi.smartFoxManager.idleMe();
         var balloonsGroup:BalloonsGroup = new BalloonsGroup();
         balloonsGroup.setupGroup(this);
         this.removeSystemByClass(SpecialAbilityControlSystem);
         shellApi.smartFoxManager.adminMessage.add(onAdminMessage);
      }
      
      override protected function addGroups() : void
      {
         var audioGroup:AudioGroup = addAudio();
         addCamera();
         addCollisions(audioGroup);
         addCharacters();
         addCharacterDialog(this.uiLayer);
         addDoors(audioGroup);
         addItems();
         addPhotos();
         addBaseSystems();
      }
      
      override protected function addBaseSystems() : void
      {
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new TimelineControlSystem());
         super.addSystem(new TimelineClipSystem());
         super.addSystem(new TweenSystem());
      }
      
      private function setupUI() : void
      {
         _menuBG = EntityUtils.createSpatialEntity(this,_hitContainer["menuBG"],_hitContainer);
         Spatial(_menuBG.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_menuBG.get(Spatial)).y = shellApi.camera.viewportHeight / 2;
         Spatial(_menuBG.get(Spatial)).width = shellApi.camera.viewportWidth * 1.05;
         Spatial(_menuBG.get(Spatial)).height = shellApi.camera.viewportHeight * 1.1;
         _title = EntityUtils.createSpatialEntity(this,_hitContainer["title"],_hitContainer);
         Spatial(_title.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_title.get(Spatial)).y = shellApi.camera.viewportHeight * 0.45;
         _instructions = EntityUtils.createSpatialEntity(this,_hitContainer["instructions"],_hitContainer);
         Spatial(_instructions.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_instructions.get(Spatial)).y = shellApi.camera.viewportHeight / 2;
         _playButton = ButtonCreator.createButtonEntity(_hitContainer["buttonConnect"],this,onPlay,null,null,null,false);
         Spatial(_playButton.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_playButton.get(Spatial)).y = shellApi.camera.viewportHeight * 0.8;
         _startButton = ButtonCreator.createButtonEntity(_hitContainer["buttonStart"],this,onConnect,null,null,null,false);
         Spatial(_startButton.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_startButton.get(Spatial)).y = shellApi.camera.viewportHeight * 0.85;
         _playAgainButton = ButtonCreator.createButtonEntity(_hitContainer["buttonAgain"],this,playAgain,null,null,null,false);
         Spatial(_playAgainButton.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_playAgainButton.get(Spatial)).y = shellApi.camera.viewportHeight * 0.77;
         _pumps = EntityUtils.createSpatialEntity(this,_hitContainer["pumps"],_hitContainer);
         _pumps.add(new Id("pumps"));
         Spatial(_pumps.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_pumps.get(Spatial)).y = shellApi.camera.viewportHeight * 0.9;
         _grid = EntityUtils.createSpatialEntity(this,_hitContainer["grid"],_hitContainer);
         Spatial(_grid.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5 - Spatial(_grid.get(Spatial)).width * 0.5;
         Spatial(_grid.get(Spatial)).y = shellApi.camera.viewportHeight * 0.1;
         _grid.add(new BalloonsGrid(_grid));
         _grid.add(new Id("grid"));
         _launchTxt = EntityUtils.createSpatialEntity(this,_hitContainer["launchTxt"]);
         _launchTxt.add(new Id("launchTxt"));
         _waitTxt = EntityUtils.createSpatialEntity(this,_hitContainer["waitTxt"]);
         _waitTxt.add(new Id("waitTxt"));
         Spatial(_launchTxt.get(Spatial)).x = Spatial(_waitTxt.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_launchTxt.get(Spatial)).y = Spatial(_waitTxt.get(Spatial)).y = shellApi.camera.viewportHeight * 0.77;
         var pumpsDisplay:Display = _pumps.get(Display);
         pumpsDisplay.displayObject.mouseEnabled = true;
         pumpsDisplay.displayObject.mouseChildren = true;
         _pump1 = ButtonCreator.createButtonEntity(_hitContainer["pumps"]["pump1"],this,onPump);
         _pump1.add(new Id("pump1"));
         _pump2 = ButtonCreator.createButtonEntity(_hitContainer["pumps"]["pump2"],this,onPump);
         _pump2.add(new Id("pump2"));
         _pump3 = ButtonCreator.createButtonEntity(_hitContainer["pumps"]["pump3"],this,onPump);
         _pump3.add(new Id("pump3"));
         _pump4 = ButtonCreator.createButtonEntity(_hitContainer["pumps"]["pump4"],this,onPump);
         _pump4.add(new Id("pump4"));
         _pump5 = ButtonCreator.createButtonEntity(_hitContainer["pumps"]["pump5"],this,onPump);
         _pump5.add(new Id("pump5"));
         _balloonRed = EntityUtils.createMovingEntity(this,_hitContainer["balloonRed"],_hitContainer);
         BitmapUtils.convertContainer(_hitContainer["balloonRed"]);
         MotionUtils.addWaveMotion(_balloonRed,new WaveMotionData("y",15,0.02,"sin",1),this);
         MotionUtils.addWaveMotion(_balloonRed,new WaveMotionData("x",8,0.008,"sin",1),this);
         TimelineUtils.convertClip(_hitContainer["balloonRed"],this,_balloonRed);
         _balloonBlue = EntityUtils.createMovingEntity(this,_hitContainer["balloonBlue"],_hitContainer);
         BitmapUtils.convertContainer(_hitContainer["balloonBlue"]);
         MotionUtils.addWaveMotion(_balloonBlue,new WaveMotionData("y",15,0.02),this);
         MotionUtils.addWaveMotion(_balloonBlue,new WaveMotionData("x",8,0.008),this);
         TimelineUtils.convertClip(_hitContainer["balloonBlue"],this,_balloonBlue);
         _sky = EntityUtils.createSpatialEntity(this,_hitContainer["sky"],_hitContainer);
         Spatial(_sky.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_sky.get(Spatial)).y = shellApi.camera.viewportHeight / 2;
         Spatial(_sky.get(Spatial)).width = shellApi.camera.viewportWidth * 1.05;
         Spatial(_sky.get(Spatial)).height = shellApi.camera.viewportHeight * 1.05;
         _ground = EntityUtils.createSpatialEntity(this,_hitContainer["ground"],_hitContainer);
         Spatial(_ground.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_ground.get(Spatial)).y = shellApi.camera.viewportHeight;
         Spatial(_ground.get(Spatial)).width = shellApi.camera.viewportWidth * 1.05;
         _status = EntityUtils.createSpatialEntity(this,_hitContainer["waiting"],_hitContainer);
         Spatial(_status.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_status.get(Spatial)).y = shellApi.camera.viewportHeight * 0.45;
         _exitButton = ButtonCreator.createButtonEntity(_hitContainer["exitButton"],this,onExit,null,null,null,false);
         Spatial(_exitButton.get(Spatial)).x = shellApi.camera.viewportWidth - Spatial(_exitButton.get(Spatial)).width * 0.8;
         Spatial(_exitButton.get(Spatial)).y = Spatial(_exitButton.get(Spatial)).height * 0.8;
         Display(_instructions.get(Display)).visible = false;
         Display(_startButton.get(Display)).visible = false;
         Display(_playAgainButton.get(Display)).visible = false;
         Display(_grid.get(Display)).visible = false;
         Display(_pumps.get(Display)).visible = false;
         Display(_balloonRed.get(Display)).visible = false;
         Display(_balloonBlue.get(Display)).visible = false;
         Display(_launchTxt.get(Display)).visible = false;
         Display(_waitTxt.get(Display)).visible = false;
         Display(_status.get(Display)).visible = false;
         shellApi.player.remove(FSMControl);
         shellApi.player.remove(CharacterMovement);
      }
      
      private function onPlay(... p) : void
      {
         Display(_playButton.get(Display)).visible = false;
         Display(_startButton.get(Display)).visible = true;
         Display(_title.get(Display)).visible = false;
         Display(_menuBG.get(Display)).visible = false;
         Spatial(_balloonRed.get(Spatial)).x = Spatial(_balloonRed.get(Spatial)).width * 0.9;
         Spatial(_balloonRed.get(Spatial)).y = shellApi.camera.viewportHeight * 0.3;
         Spatial(_balloonBlue.get(Spatial)).x = shellApi.camera.viewportWidth - Spatial(_balloonBlue.get(Spatial)).width * 0.9;
         Spatial(_balloonBlue.get(Spatial)).y = shellApi.camera.viewportHeight * 0.3;
         Display(_instructions.get(Display)).visible = true;
      }
      
      private function onConnect(... p) : void
      {
         Display(_startButton.get(Display)).visible = false;
         Display(_status.get(Display)).visible = true;
         Display(_instructions.get(Display)).visible = false;
         Display(_pumps.get(Display)).visible = true;
         if(!shellApi.smartFox.isConnected)
         {
            shellApi.smartFoxManager.connect();
            shellApi.smartFoxManager.loggedIn.addOnce(onLogin);
         }
         else
         {
            onLogin();
         }
      }
      
      private function onLogin() : void
      {
         shellApi.smartFoxManager.updateCharData();
         shellApi.smartFox.send(new ExtensionRequest("playBalloons"));
         Display(_menuBG.get(Display)).visible = false;
         Display(_title.get(Display)).visible = false;
      }
      
      private function playAgain(... p) : void
      {
         shellApi.smartFox.send(new LeaveRoomRequest(shellApi.smartFox.lastJoinedRoom));
         resetGame();
         Display(_playAgainButton.get(Display)).visible = false;
         Display(_balloonRed.get(Display)).visible = false;
         Timeline(_balloonRed.get(Timeline)).gotoAndStop(0);
         Display(_balloonBlue.get(Display)).visible = false;
         Timeline(_balloonBlue.get(Timeline)).gotoAndStop(0);
         Display(shellApi.player.get(Display)).visible = false;
         onConnect();
      }
      
      private function backToMenu() : void
      {
         Display(_playButton.get(Display)).visible = true;
         Display(_status.get(Display)).visible = true;
         Display(_balloonRed.get(Display)).visible = false;
         Display(_balloonBlue.get(Display)).visible = false;
         Display(_playAgainButton.get(Display)).visible = false;
         Display(shellApi.player.get(Display)).visible = false;
         Display(_menuBG.get(Display)).visible = true;
         Display(_title.get(Display)).visible = true;
         shellApi.smartFox.removeEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSUserExit);
      }
      
      private function onPump(pump:Entity) : void
      {
         var id:String = null;
         var column:int = 0;
         var balloonsGroup:BalloonsGroup = this.getGroupById("balloonsGroup") as BalloonsGroup;
         if(balloonsGroup.whosTurn == shellApi.smartFox.mySelf.playerId)
         {
            id = Id(pump.get(Id)).id;
            column = int(id.slice(4));
            if(balloonsGroup.columnAvailable(column))
            {
               balloonsGroup.fillBalloon(column);
            }
         }
      }
      
      public function playerTurn($playerId:int) : void
      {
         if($playerId == shellApi.smartFox.mySelf.playerId)
         {
            updateLaunchTxt();
            Display(_launchTxt.get(Display)).visible = true;
            Display(_waitTxt.get(Display)).visible = false;
            AudioUtils.play(this,"effects/selection_03.mp3");
         }
         else if($playerId > 0)
         {
            Display(_launchTxt.get(Display)).visible = false;
            Display(_waitTxt.get(Display)).visible = true;
         }
      }
      
      private function updateLaunchTxt() : void
      {
         var c:int = 0;
         var balloonsGroup:BalloonsGroup = this.getGroupById("balloonsGroup") as BalloonsGroup;
         var display:Display = _launchTxt.get(Display);
         for(c = 1; c < 5; )
         {
            if(!balloonsGroup.columnAvailable(c))
            {
               display.displayObject["col" + c].visible = false;
            }
            else
            {
               display.displayObject["col" + c].visible = true;
            }
            c++;
         }
      }
      
      private function activatePlayer($user:SFSUser) : void
      {
         var avatar:* = null;
         var balloonSpatial:Spatial = null;
         var skin:Skin = new Skin();
         var pumpSpatial:Spatial = _pumps.get(Spatial);
         if($user.playerId == 1)
         {
            Display(_balloonRed.get(Display)).visible = true;
            if($user.isItMe)
            {
               balloonSpatial = _balloonRed.get(Spatial);
               Spatial(shellApi.player.get(Spatial)).x = balloonSpatial.x;
               Spatial(shellApi.player.get(Spatial)).y = pumpSpatial.y;
               CharUtils.setAnim(shellApi.player,Stand);
               CharUtils.setDirection(shellApi.player,true);
               Display(shellApi.player.get(Display)).visible = true;
            }
            else
            {
               _opponentAvatar = createPlayerAvatar($user);
            }
         }
         else
         {
            Display(_balloonBlue.get(Display)).visible = true;
            if($user.isItMe)
            {
               balloonSpatial = _balloonBlue.get(Spatial);
               Spatial(shellApi.player.get(Spatial)).x = balloonSpatial.x;
               Spatial(shellApi.player.get(Spatial)).y = pumpSpatial.y;
               CharUtils.setAnim(shellApi.player,Stand);
               CharUtils.setDirection(shellApi.player,false);
               Display(shellApi.player.get(Display)).visible = true;
            }
            else
            {
               _opponentAvatar = createPlayerAvatar($user);
            }
         }
      }
      
      private function createPlayerAvatar($user:User) : Entity
      {
         var entity:Entity = null;
         var balloonSpatial:Spatial = null;
         var charGroup:CharacterGroup = getGroupById("characterGroup") as CharacterGroup;
         var user_look_var:UserVariable = $user.getVariable("char_look");
         var lookData:LookData = new LookConverter().lookDataFromLookString(user_look_var.getStringValue());
         var pumpSpatial:Spatial = _pumps.get(Spatial);
         if($user.playerId == 1)
         {
            balloonSpatial = _balloonRed.get(Spatial);
            entity = charGroup.createNpc($user.name,lookData,balloonSpatial.x,pumpSpatial.y + 32,"right","",null,npcLoaded);
         }
         else
         {
            balloonSpatial = _balloonBlue.get(Spatial);
            entity = charGroup.createNpc($user.name,lookData,balloonSpatial.x,pumpSpatial.y + 32,"left","",null,npcLoaded);
         }
         return entity;
      }
      
      private function npcLoaded(charEntity:Entity) : void
      {
         Sleep(charEntity.get(Sleep)).sleeping = false;
         Sleep(charEntity.get(Sleep)).ignoreOffscreenSleep = true;
      }
      
      private function deactivatePlayer($user:SFSUser) : void
      {
         if($user.playerId == 1)
         {
            Display(_balloonRed.get(Display)).visible = false;
         }
         else
         {
            Display(_balloonBlue.get(Display)).visible = false;
         }
         if($user.isItMe)
         {
            Display(shellApi.player.get(Display)).visible = false;
         }
         else if(_opponentAvatar)
         {
            this.removeEntity(_opponentAvatar);
            _opponentAvatar = null;
         }
         var balloonsGroup:BalloonsGroup = this.getGroupById("balloonsGroup") as BalloonsGroup;
         balloonsGroup.endGame();
      }
      
      private function onAdminMessage($message:String) : void
      {
         var dialogBox:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,$message)) as ConfirmationDialogBox;
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = true;
         dialogBox.init(this.overlayContainer);
      }
      
      protected function onSFSExtension($event:SFSEvent) : void
      {
         var balloonsGroup:BalloonsGroup = null;
         switch($event.params.cmd)
         {
            case "PR":
               shellApi.smartFox.send(new ExtensionRequest("PR",null,shellApi.smartFox.lastJoinedRoom));
               break;
            case "startGame":
               Display(_status.get(Display)).visible = false;
               playerTurn(ISFSObject($event.params.params).getInt("whosTurn"));
               balloonsGroup = this.getGroupById("balloonsGroup") as BalloonsGroup;
               balloonsGroup.playerTurn(ISFSObject($event.params.params).getInt("whosTurn"));
               Display(_grid.get(Display)).visible = true;
               shellApi.track("SFSGamePlayed","Balloons");
               break;
            case "concludeGame":
               concludeGame(ISFSObject($event.params.params).getInt("winnerId"));
               Display(_launchTxt.get(Display)).visible = false;
               Display(_waitTxt.get(Display)).visible = true;
         }
      }
      
      protected function onSFSDisconnect(event:SFSEvent) : void
      {
         var dialogBox:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,"Disconnected from server!",Command.create(shellApi.loadScene,Town,4720,880))) as ConfirmationDialogBox;
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = true;
         dialogBox.init(this.overlayContainer);
      }
      
      protected function onSFSRoomJoin(event:SFSEvent) : void
      {
         for each(var user:SFSUser in shellApi.smartFox.lastJoinedRoom.userList)
         {
            activatePlayer(user);
         }
         updateStatusMessage("finding player");
         shellApi.smartFox.addEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.addEventListener("userExitRoom",onSFSUserExit);
      }
      
      protected function onSFSUserExit(event:SFSEvent) : void
      {
         if(Room(event.params.room) == shellApi.smartFox.lastJoinedRoom)
         {
            deactivatePlayer(event.params.user);
            Display(_status.get(Display)).visible = true;
            resetGame();
            updateStatusMessage("finding another player");
         }
      }
      
      protected function onSFSUserEnter(event:SFSEvent) : void
      {
         activatePlayer(event.params.user);
         Display(_status.get(Display)).visible = false;
      }
      
      private function updateStatusMessage($message:String) : void
      {
         Display(_status.get(Display)).displayObject["message"].text = $message;
      }
      
      private function concludeGame($winnerId:int) : void
      {
         _whoWon = $winnerId;
         if(_whoWon == shellApi.smartFox.mySelf.playerId)
         {
            Display(_waitTxt.get(Display)).displayObject["txt"].text = "You win!";
            AudioUtils.play(this,"effects/puzzle_complete_01.mp3");
            CharUtils.setAnim(shellApi.player,Score);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Grief);
            }
         }
         else if(_whoWon == -1)
         {
            Display(_waitTxt.get(Display)).displayObject["txt"].text = "It\'s a draw!";
            AudioUtils.play(this,"effects/puzzle_complete_01.mp3");
            SceneUtil.addTimedEvent(this,new TimedEvent(4,1,showPlayAgain));
         }
         else
         {
            Display(_waitTxt.get(Display)).displayObject["txt"].text = "You lose!";
            AudioUtils.play(this,"effects/retro_loss_01.mp3");
            CharUtils.setAnim(shellApi.player,Grief);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Score);
            }
         }
         shellApi.smartFox.removeEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSUserExit);
      }
      
      public function popLastBalloon() : void
      {
         if(_whoWon == 1)
         {
            Timeline(_balloonBlue.get(Timeline)).play();
            AudioUtils.play(this,"effects/balloon_pop_03.mp3",0.7);
         }
         else
         {
            Timeline(_balloonRed.get(Timeline)).play();
            AudioUtils.play(this,"effects/balloon_pop_03.mp3",0.7);
         }
         if(_whoWon == shellApi.smartFox.mySelf.playerId)
         {
            CharUtils.setAnim(shellApi.player,Laugh);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Cry);
            }
         }
         else
         {
            CharUtils.setAnim(shellApi.player,Cry);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Laugh);
            }
         }
         showPlayAgain();
      }
      
      private function showPlayAgain() : void
      {
         Display(_launchTxt.get(Display)).visible = false;
         Display(_waitTxt.get(Display)).visible = false;
         Display(_playAgainButton.get(Display)).visible = true;
         DisplayUtils.moveToTop(Display(_playAgainButton.get(Display)).displayObject);
      }
      
      private function onExit(... p) : void
      {
         sfsReset();
         shellApi.loadScene(Arcade);
      }
      
      private function resetGame() : void
      {
         Display(_waitTxt.get(Display)).displayObject["txt"].text = "wait for your turn";
         if(_opponentAvatar)
         {
            this.removeEntity(_opponentAvatar);
            _opponentAvatar = null;
         }
         Display(_grid.get(Display)).visible = false;
         var balloonsGroup:BalloonsGroup = this.getGroupById("balloonsGroup") as BalloonsGroup;
         balloonsGroup.endGame();
      }
   }
}

