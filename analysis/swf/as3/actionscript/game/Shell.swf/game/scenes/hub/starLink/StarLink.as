package game.scenes.hub.starLink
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
   import engine.components.Spatial;
   import engine.systems.MotionSystem;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.character.Skin;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.animation.entity.character.Cry;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Laugh;
   import game.data.animation.entity.character.Proud;
   import game.data.animation.entity.character.Stand;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.scene.SceneParser;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.GameScene;
   import game.scenes.hub.arcade.Arcade;
   import game.scenes.hub.town.Town;
   import game.systems.input.InteractionSystem;
   import game.systems.specialAbility.SpecialAbilityControlSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class StarLink extends GameScene
   {
      
      private const CMD_PLAYER_READY:String = "PR";
      
      private var _hitContainer:DisplayObjectContainer;
      
      private var _logTextField:TextField;
      
      private var _starLinkGroup:StarLinkGroup;
      
      private var _menuBG:Entity;
      
      private var _title:Entity;
      
      private var _ship1:Entity;
      
      private var _ship2:Entity;
      
      private var _score1:Entity;
      
      private var _score2:Entity;
      
      private var _planet:Entity;
      
      private var _sky:Entity;
      
      private var _stars:Entity;
      
      private var _status:Entity;
      
      private var _playButton:Entity;
      
      private var _startButton:Entity;
      
      private var _leaveButton:Entity;
      
      private var _turn:Entity;
      
      private var _turnCenter:Spatial;
      
      private var _exitButton:Entity;
      
      private var _instructions:Entity;
      
      private var _opponentAvatar:Entity;
      
      public function StarLink()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/starLink/";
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
         shellApi.smartFox.removeEventListener("roomVariablesUpdate",onRoomVars);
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
         _starLinkGroup = this.addChildGroup(new StarLinkGroup(this,_hitContainer["board"],shellApi.smartFox)) as StarLinkGroup;
         var bounds:Rectangle = _starLinkGroup.container.getBounds(_hitContainer);
         var oX:Number = _starLinkGroup.container.x - bounds.x;
         var oY:Number = _starLinkGroup.container.y - bounds.y;
         _starLinkGroup.container.x = shellApi.camera.viewportWidth * 0.5 - bounds.width * 0.5 + oX;
         _starLinkGroup.container.y = shellApi.camera.viewportHeight * 0.4 - bounds.height * 0.5 + oY;
         setupUI();
         shellApi.smartFox.addEventListener("roomJoin",onSFSRoomJoin);
         shellApi.smartFox.addEventListener("roomVariablesUpdate",onRoomVars);
         shellApi.smartFox.addEventListener("connectionLost",onSFSDisconnect);
         shellApi.smartFox.addEventListener("extensionResponse",onSFSExtension);
         shellApi.smartFoxManager.idleMe();
         SceneUtil.setCameraPoint(this,shellApi.camera.viewportWidth / 2,shellApi.camera.viewportHeight / 2,true);
         shellApi.smartFoxManager.adminMessage.add(onAdminMessage);
         this.removeSystemByClass(SpecialAbilityControlSystem);
      }
      
      override protected function addBaseSystems() : void
      {
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new TimelineControlSystem());
         super.addSystem(new TimelineClipSystem());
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
      
      private function setupUI() : void
      {
         _menuBG = EntityUtils.createSpatialEntity(this,_hitContainer["menuBG"],_hitContainer);
         Spatial(_menuBG.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_menuBG.get(Spatial)).y = shellApi.camera.viewportHeight / 2;
         Spatial(_menuBG.get(Spatial)).width = shellApi.camera.viewportWidth * 1.05;
         Spatial(_menuBG.get(Spatial)).height = shellApi.camera.viewportHeight * 1.05;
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
         Display(_startButton.get(Display)).visible = false;
         _leaveButton = ButtonCreator.createButtonEntity(_hitContainer["leaveButton"],this,leaveGame,null,null,null,false);
         Spatial(_leaveButton.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_leaveButton.get(Spatial)).y = shellApi.camera.viewportHeight * 0.8;
         Display(_leaveButton.get(Display)).visible = false;
         _exitButton = ButtonCreator.createButtonEntity(_hitContainer["exitButton"],this,onExit,null,null,null,false);
         Spatial(_exitButton.get(Spatial)).x = shellApi.camera.viewportWidth - Spatial(_exitButton.get(Spatial)).width * 0.8;
         Spatial(_exitButton.get(Spatial)).y = Spatial(_exitButton.get(Spatial)).height * 0.8;
         _ship1 = EntityUtils.createSpatialEntity(this,_hitContainer["ship1"],_hitContainer);
         BitmapTimelineCreator.convertToBitmapTimeline(_ship1,_hitContainer["ship1"]);
         Spatial(_ship1.get(Spatial)).x = 130;
         Spatial(_ship1.get(Spatial)).y = shellApi.camera.viewportHeight - 160;
         _ship2 = EntityUtils.createSpatialEntity(this,_hitContainer["ship2"],_hitContainer);
         BitmapTimelineCreator.convertToBitmapTimeline(_ship2,_hitContainer["ship2"]);
         Spatial(_ship2.get(Spatial)).x = shellApi.camera.viewportWidth - 130;
         Spatial(_ship2.get(Spatial)).y = shellApi.camera.viewportHeight - 160;
         this.sceneData.bounds.bottom = Spatial(_ship2.get(Spatial)).y + 100;
         _score1 = EntityUtils.createSpatialEntity(this,_hitContainer["scoreP1"],_hitContainer);
         Spatial(_score1.get(Spatial)).x = _ship1.get(Spatial).x;
         Spatial(_score1.get(Spatial)).y = Spatial(_score1.get(Spatial)).height * 1;
         _score2 = EntityUtils.createSpatialEntity(this,_hitContainer["scoreP2"],_hitContainer);
         Spatial(_score2.get(Spatial)).x = _ship2.get(Spatial).x;
         Spatial(_score2.get(Spatial)).y = Spatial(_score1.get(Spatial)).height * 1;
         _status = EntityUtils.createSpatialEntity(this,_hitContainer["waiting"],_hitContainer);
         Spatial(_status.get(Spatial)).x = shellApi.camera.viewportWidth * 0.5;
         Spatial(_status.get(Spatial)).y = shellApi.camera.viewportHeight * 0.8;
         _planet = EntityUtils.createSpatialEntity(this,_hitContainer["planet"],_hitContainer);
         Spatial(_planet.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_planet.get(Spatial)).y = shellApi.camera.viewportHeight;
         _sky = EntityUtils.createSpatialEntity(this,_hitContainer["sky"],_hitContainer);
         Spatial(_sky.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_sky.get(Spatial)).y = shellApi.camera.viewportHeight / 2;
         Spatial(_sky.get(Spatial)).width = shellApi.camera.viewportWidth * 1.05;
         Spatial(_sky.get(Spatial)).height = shellApi.camera.viewportHeight * 1.05;
         _stars = EntityUtils.createSpatialEntity(this,_hitContainer["skyStars"],_hitContainer);
         Spatial(_stars.get(Spatial)).x = shellApi.camera.viewportWidth / 2;
         Spatial(_stars.get(Spatial)).y = shellApi.camera.viewportHeight / 2;
         Spatial(_stars.get(Spatial)).width = shellApi.camera.viewportWidth * 1.05;
         Spatial(_stars.get(Spatial)).height = shellApi.camera.viewportHeight * 1.05;
         Display(_instructions.get(Display)).visible = false;
         Display(_ship1.get(Display)).visible = false;
         Display(_ship2.get(Display)).visible = false;
         Timeline(_ship1.get(Timeline)).gotoAndStop(0);
         Timeline(_ship2.get(Timeline)).gotoAndStop(0);
         Display(_score1.get(Display)).visible = false;
         Display(_score2.get(Display)).visible = false;
         Display(_status.get(Display)).visible = false;
         _turn = EntityUtils.createSpatialEntity(this,_hitContainer["turn"],_hitContainer);
         var turnSpatial:Spatial = _turn.get(Spatial);
         turnSpatial.x = shellApi.camera.viewportWidth * 0.5;
         turnSpatial.y = shellApi.camera.viewportHeight * 0.9;
         _turnCenter = new Spatial(turnSpatial.x,turnSpatial.y);
         Display(_turn.get(Display)).visible = false;
         _starLinkGroup.container.visible = false;
         shellApi.player.remove(CharacterMovement);
         Display(shellApi.player.get(Display)).visible = false;
      }
      
      private function onPlay(... p) : void
      {
         Display(_playButton.get(Display)).visible = false;
         Display(_startButton.get(Display)).visible = true;
         Display(_title.get(Display)).visible = false;
         Display(_menuBG.get(Display)).visible = false;
         Display(_instructions.get(Display)).visible = true;
      }
      
      private function onConnect(... p) : void
      {
         Display(_startButton.get(Display)).visible = false;
         Display(_status.get(Display)).visible = true;
         Display(_instructions.get(Display)).visible = false;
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
         shellApi.smartFox.send(new ExtensionRequest("playStarLink"));
         Display(_menuBG.get(Display)).visible = false;
         Display(_title.get(Display)).visible = false;
      }
      
      private function leaveGame(... p) : void
      {
         shellApi.smartFox.send(new LeaveRoomRequest(shellApi.smartFox.lastJoinedRoom));
         resetGame();
         backToMenu();
         Display(_status.get(Display)).visible = false;
         updateStatusMessage("");
      }
      
      private function onExit(... p) : void
      {
         sfsReset();
         shellApi.loadScene(Arcade);
      }
      
      protected function onSFSExtension($event:SFSEvent) : void
      {
         switch($event.params.cmd)
         {
            case "PR":
               shellApi.smartFox.send(new ExtensionRequest("PR",null,shellApi.smartFox.lastJoinedRoom));
               break;
            case "startGame":
               Display(_score1.get(Display)).visible = true;
               Display(_score2.get(Display)).visible = true;
               _starLinkGroup.container.visible = true;
               Display(_status.get(Display)).visible = false;
               _starLinkGroup.container.mouseEnabled = true;
               _starLinkGroup.container.mouseChildren = true;
               _starLinkGroup.playerTurn(ISFSObject($event.params.params).getInt("whosTurn"));
               Display(_turn.get(Display)).visible = true;
               shellApi.track("SFSGamePlayed","StarLink");
               break;
            case "concludeGame":
               concludeGame(ISFSObject($event.params.params).getInt("winnerId"));
         }
      }
      
      public function playerTurn($playerId:int) : void
      {
         if($playerId == shellApi.smartFox.mySelf.playerId)
         {
            Display(_turn.get(Display)).displayObject["message"].text = "your turn!";
            AudioUtils.play(this,"effects/selection_03.mp3");
         }
         else
         {
            Display(_turn.get(Display)).displayObject["message"].text = "their turn";
         }
         if($playerId == 1)
         {
            Timeline(_ship1.get(Timeline)).gotoAndStop(1);
            Timeline(_ship2.get(Timeline)).gotoAndStop(0);
            Spatial(_turn.get(Spatial)).x = Spatial(_ship1.get(Spatial)).x;
         }
         else
         {
            Timeline(_ship1.get(Timeline)).gotoAndStop(0);
            Timeline(_ship2.get(Timeline)).gotoAndStop(1);
            Spatial(_turn.get(Spatial)).x = Spatial(_ship2.get(Spatial)).x;
         }
      }
      
      private function activatePlayer($user:SFSUser) : void
      {
         var avatar:* = null;
         var skin:Skin = new Skin();
         if($user.playerId == 1)
         {
            Display(_ship1.get(Display)).visible = true;
            if($user.isItMe)
            {
               Spatial(shellApi.player.get(Spatial)).x = Spatial(_ship1.get(Spatial)).x;
               Spatial(shellApi.player.get(Spatial)).y = Spatial(_ship1.get(Spatial)).y - 10;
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
            Display(_ship2.get(Display)).visible = true;
            if($user.isItMe)
            {
               Spatial(shellApi.player.get(Spatial)).x = Spatial(_ship2.get(Spatial)).x;
               Spatial(shellApi.player.get(Spatial)).y = Spatial(_ship2.get(Spatial)).y - 10;
               CharUtils.setAnim(shellApi.player,Stand);
               CharUtils.setDirection(shellApi.player,false);
               Display(shellApi.player.get(Display)).visible = true;
            }
            else
            {
               _opponentAvatar = createPlayerAvatar($user);
            }
         }
         DisplayUtils.moveToTop(Display(_ship1.get(Display)).displayObject);
         DisplayUtils.moveToTop(Display(_ship2.get(Display)).displayObject);
         DisplayUtils.moveToTop(Display(_turn.get(Display)).displayObject);
      }
      
      private function createPlayerAvatar($user:User) : Entity
      {
         var entity:Entity = null;
         var shipSpatial:Spatial = null;
         var charGroup:CharacterGroup = getGroupById("characterGroup") as CharacterGroup;
         var user_look_var:UserVariable = $user.getVariable("char_look");
         var lookData:LookData = new LookConverter().lookDataFromLookString(user_look_var.getStringValue());
         if($user.playerId == 1)
         {
            shipSpatial = _ship1.get(Spatial);
            entity = charGroup.createNpc($user.name,lookData,shipSpatial.x,shipSpatial.y + 25,"right","",null,npcLoaded);
         }
         else
         {
            shipSpatial = _ship2.get(Spatial);
            entity = charGroup.createNpc($user.name,lookData,shipSpatial.x,shipSpatial.y + 25,"left","",null,npcLoaded);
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
            Display(_ship1.get(Display)).visible = false;
         }
         else
         {
            Display(_ship2.get(Display)).visible = false;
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
         _starLinkGroup.endGame();
      }
      
      protected function onSFSRoomJoin(event:SFSEvent) : void
      {
         Display(_ship1.get(Display)).visible = false;
         Display(_ship2.get(Display)).visible = false;
         for each(var user:SFSUser in shellApi.smartFox.lastJoinedRoom.userList)
         {
            activatePlayer(user);
         }
         updateStatusMessage("finding player");
         shellApi.smartFox.addEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.addEventListener("userExitRoom",onSFSUserExit);
      }
      
      protected function onSFSDisconnect(event:SFSEvent) : void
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
      
      protected function onSFSUserEnter(event:SFSEvent) : void
      {
         activatePlayer(event.params.user);
         Display(_status.get(Display)).visible = false;
      }
      
      protected function onSFSUserExit(event:SFSEvent) : void
      {
         if(Room(event.params.room) == shellApi.smartFox.lastJoinedRoom)
         {
            deactivatePlayer(event.params.user);
            Display(_status.get(Display)).visible = true;
            Display(_score1.get(Display)).visible = false;
            Display(_score2.get(Display)).visible = false;
            resetGame();
            _starLinkGroup.container.visible = false;
            updateStatusMessage("finding another player");
         }
      }
      
      private function resetGame() : void
      {
         Display(_score1.get(Display)).displayObject["score"].text = 0;
         Display(_score2.get(Display)).displayObject["score"].text = 0;
         Timeline(_ship1.get(Timeline)).gotoAndStop(0);
         Timeline(_ship2.get(Timeline)).gotoAndStop(0);
         if(_opponentAvatar)
         {
            this.removeEntity(_opponentAvatar);
            _opponentAvatar = null;
         }
         Display(_turn.get(Display)).visible = false;
         _starLinkGroup.endGame();
      }
      
      private function backToMenu() : void
      {
         Display(_playButton.get(Display)).visible = true;
         Display(_status.get(Display)).visible = true;
         Display(_ship1.get(Display)).visible = false;
         Display(_ship2.get(Display)).visible = false;
         Display(_score1.get(Display)).visible = false;
         Display(_score2.get(Display)).visible = false;
         Display(_leaveButton.get(Display)).visible = false;
         Display(shellApi.player.get(Display)).visible = false;
         Display(_menuBG.get(Display)).visible = true;
         Display(_title.get(Display)).visible = true;
         shellApi.smartFox.removeEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSUserExit);
      }
      
      private function concludeGame($winnerId:int) : void
      {
         Spatial(_turn.get(Spatial)).x = _turnCenter.x;
         if($winnerId == shellApi.smartFox.mySelf.playerId)
         {
            AudioUtils.play(this,"effects/puzzle_complete_01.mp3");
            Display(_turn.get(Display)).displayObject["message"].text = "you win!";
            CharUtils.setAnim(shellApi.player,Laugh);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Cry);
            }
         }
         else if(Display(_score1.get(Display)).displayObject["score"].text == Display(_score2.get(Display)).displayObject["score"].text)
         {
            AudioUtils.play(this,"effects/puzzle_complete_01.mp3");
            Display(_turn.get(Display)).displayObject["message"].text = "it\'s a draw!";
         }
         else
         {
            AudioUtils.play(this,"effects/retro_loss_01.mp3");
            Display(_turn.get(Display)).displayObject["message"].text = "you lose!";
            CharUtils.setAnim(shellApi.player,Cry);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Laugh);
            }
         }
         Timeline(_ship1.get(Timeline)).gotoAndStop(0);
         Timeline(_ship2.get(Timeline)).gotoAndStop(0);
         Display(_leaveButton.get(Display)).visible = true;
         shellApi.smartFox.removeEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSUserExit);
      }
      
      protected function onRoomVars($event:SFSEvent) : void
      {
         var room:Room = $event.params.room as Room;
         var changedVars:Array = $event.params.changedVars as Array;
         if(changedVars.indexOf("scoreP1") != -1 || changedVars.indexOf("scoreP2") != -1)
         {
            Display(_score1.get(Display)).displayObject["score"].text = room.getVariable("scoreP1").getIntValue();
            Display(_score2.get(Display)).displayObject["score"].text = room.getVariable("scoreP2").getIntValue();
         }
      }
      
      private function updateStatusMessage($message:String) : void
      {
         Display(_status.get(Display)).displayObject["message"].text = $message;
      }
      
      public function score($playerId:int) : void
      {
         if($playerId == shellApi.smartFox.mySelf.playerId)
         {
            CharUtils.setAnim(shellApi.player,Proud);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Grief);
            }
         }
         else
         {
            CharUtils.setAnim(shellApi.player,Grief);
            if(_opponentAvatar)
            {
               CharUtils.setAnim(_opponentAvatar,Proud);
            }
         }
      }
      
      protected function onAdminMessage($message:String) : void
      {
         var dialogBox:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,$message)) as ConfirmationDialogBox;
         dialogBox.darkenBackground = true;
         dialogBox.pauseParent = true;
         dialogBox.init(this.overlayContainer);
      }
      
      public function get opponentAvatar() : Entity
      {
         return _opponentAvatar;
      }
   }
}

