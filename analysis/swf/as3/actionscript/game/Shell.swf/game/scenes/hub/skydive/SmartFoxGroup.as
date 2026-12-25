package game.scenes.hub.skydive
{
   import com.smartfoxserver.v2.SmartFox;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.Room;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import com.smartfoxserver.v2.requests.LeaveRoomRequest;
   import engine.group.Group;
   import engine.util.Command;
   import game.scenes.hub.arcade.Arcade;
   import org.osflash.signals.Signal;
   
   public class SmartFoxGroup extends Group
   {
      
      public static var GROUP_ID:String = "smartFoxGroup";
      
      public static const START_GAME:String = "startGame";
      
      public var connected:Signal;
      
      public var loginError:Signal;
      
      public var connectedHttp:Signal;
      
      public var loggedIn:Signal;
      
      public var roomAdded:Signal;
      
      public var roomJoined:Signal;
      
      public var roomVars:Signal;
      
      public var connectionLost:Signal;
      
      public var extensionResponse:Signal;
      
      public var startGame:Signal;
      
      public var userEntered:Signal;
      
      public var userExitted:Signal;
      
      private var _smartFox:SmartFox;
      
      private var _gameOn:Boolean;
      
      public function SmartFoxGroup()
      {
         super();
         super.id = GROUP_ID;
      }
      
      override public function destroy() : void
      {
         _smartFox.removeEventListener("connection",onConnect);
         _smartFox.removeEventListener("login",onLogin);
         _smartFox.removeEventListener("roomJoin",onRoomJoin);
         _smartFox.removeEventListener("connectionLost",onConnectionLost);
         _smartFox.removeEventListener("extensionResponse",onExtension);
         _smartFox.removeEventListener("roomAdd",onRoomAdd);
         _smartFox.removeEventListener("userEnterRoom",onUserEnter);
         _smartFox.removeEventListener("userExitRoom",onUserExit);
         connected.removeAll();
         loginError.removeAll();
         connectedHttp.removeAll();
         loggedIn.removeAll();
         roomJoined.removeAll();
         roomVars.removeAll();
         connectionLost.removeAll();
         extensionResponse.removeAll();
         roomAdded.removeAll();
         startGame.removeAll();
         userEntered.removeAll();
         userExitted.removeAll();
         leaveRoom();
         super.destroy();
      }
      
      public function setupGroup(parent:Group) : void
      {
         connected = new Signal(SFSEvent);
         loginError = new Signal(SFSEvent);
         connectedHttp = new Signal(SFSEvent);
         loggedIn = new Signal(SFSEvent);
         roomAdded = new Signal(SFSEvent);
         roomJoined = new Signal(Array);
         roomVars = new Signal(SFSEvent);
         connectionLost = new Signal(SFSEvent);
         extensionResponse = new Signal(SFSEvent);
         startGame = new Signal(SFSEvent);
         userEntered = new Signal(User);
         userExitted = new Signal(User);
         parent.addChildGroup(this);
         _smartFox = shellApi.smartFoxManager.smartFox;
         _smartFox.addEventListener("connection",onConnect);
         _smartFox.addEventListener("connectionLost",onConnectionLost);
         _smartFox.addEventListener("login",onLogin);
         _smartFox.addEventListener("roomJoin",onRoomJoin);
         _smartFox.addEventListener("userEnterRoom",onUserEnter);
         _smartFox.addEventListener("userExitRoom",onUserExit);
         _smartFox.addEventListener("extensionResponse",onExtension);
      }
      
      protected function onConnect(event:SFSEvent) : void
      {
         if(event.params.success)
         {
            trace("onConnect success");
         }
         else
         {
            trace("onConnect error : " + event.params.errorMessage);
         }
         connected.dispatch(event);
      }
      
      protected function onLogin(event:SFSEvent) : void
      {
         trace("onLogin");
         loggedIn.dispatch(event);
      }
      
      protected function onRoomAdd(event:SFSEvent) : void
      {
         trace("onRoomAdded");
         roomAdded.dispatch(event);
      }
      
      protected function onRoomJoin(event:SFSEvent) : void
      {
         trace("onRoomJoin");
         roomJoined.dispatch(event.params.room.playerList);
      }
      
      protected function onConnectionLost(event:SFSEvent) : void
      {
         trace("onConnectionLost : " + event.params.reason);
         connectionLost.dispatch(event);
      }
      
      protected function onExtension(event:SFSEvent) : void
      {
         trace("onExtension : " + event.params.cmd);
         extensionResponse.dispatch(event);
         if(event.params.cmd == "startGame")
         {
            startGame.dispatch(event);
         }
      }
      
      public function get smartFox() : SmartFox
      {
         return _smartFox;
      }
      
      protected function onUserEnter(event:SFSEvent) : void
      {
         userEntered.dispatch(event.params.user);
      }
      
      protected function onUserExit(event:SFSEvent) : void
      {
         if(Room(event.params.room) == shellApi.smartFox.lastJoinedRoom)
         {
            userExitted.dispatch(event.params.user);
         }
      }
      
      public function gameConnect(game:String) : void
      {
         if(!_smartFox.isConnected)
         {
            shellApi.smartFoxManager.connect();
            shellApi.smartFoxManager.loggedIn.addOnce(Command.create(addPlayerToGame,game));
         }
         else
         {
            addPlayerToGame(game);
         }
      }
      
      public function gameLogin(game:String) : void
      {
         _smartFox.send(new ExtensionRequest(game));
      }
      
      public function disconnectGame() : void
      {
         leaveRoom();
      }
      
      public function exitGame() : void
      {
         shellApi.loadScene(Arcade);
      }
      
      public function leaveRoom() : void
      {
         if(shellApi.smartFox.lastJoinedRoom != null)
         {
            _smartFox.send(new LeaveRoomRequest(shellApi.smartFox.lastJoinedRoom));
         }
      }
      
      protected function addPlayerToGame(game:String) : void
      {
         var myUser:User = super.shellApi.smartFox.mySelf;
         if(myUser.getVariable("char_look") == null)
         {
            super.shellApi.smartFoxManager.charUpdated.addOnce(Command.create(gameLogin,game));
            super.shellApi.smartFoxManager.updateCharData();
         }
         else
         {
            gameLogin(game);
         }
      }
   }
}

