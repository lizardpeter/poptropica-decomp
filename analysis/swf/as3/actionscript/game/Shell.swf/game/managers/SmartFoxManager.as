package game.managers
{
   import com.poptropica.AppConfig;
   import com.smartfoxserver.v2.SmartFox;
   import com.smartfoxserver.v2.bitswarm.AirUDPManager;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.Room;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import com.smartfoxserver.v2.requests.LeaveRoomRequest;
   import com.smartfoxserver.v2.requests.LoginRequest;
   import engine.Manager;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.comm.PopResponse;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.systems.PerformanceMonitorSystem;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import org.osflash.signals.Signal;
   
   public class SmartFoxManager extends Manager
   {
      
      public static const SFS_LOCAL_TEST:Boolean = false;
      
      public static const SFS_LOCAL_ADD:String = "127.0.0.1";
      
      public static const SFS_DEV_ADDRESS:String = "sfs-dev.poptropica.com";
      
      public static const SFS_LIVE_ADDRESS:String = "sfs.poptropica.com";
      
      public static const SFS_PORT:int = 9933;
      
      public static const UDP_ENABLED:Boolean = false;
      
      public static const HTTP_ENABLED:Boolean = false;
      
      public static const USER_CHAR_NAME:String = "char_name";
      
      public static const USER_CHAR_LOOK:String = "char_look";
      
      public static const USER_CHAR_ABILITIES:String = "char_abilities";
      
      public static var TEST_MODE_ON:Boolean = false;
      
      public static const CMD_PLAYERIDLE:String = "PI";
      
      public static const CMD_GET_ANTS:String = "A_GA";
      
      public static const CMD_CLR_ANTS:String = "A_CA";
      
      public static const CMD_VIEW_PORT:String = "A_VP";
      
      public static const CMD_ANT_RESPONSE:String = "A_R";
      
      public static const CMD_UPDATE_LOC:String = "UL";
      
      public static const CMD_UPDATE_CHAR:String = "UC";
      
      public static const CMD_GET_STATS:String = "GS";
      
      public static const KEY_SFS_CLIENT_VERSION:String = "V";
      
      public static const KEY_SOFT_CAPPED:String = "S_CAP";
      
      public static const KEY_ANT_NUM:String = "A_N";
      
      public static const KEY_ANT_TOTAL:String = "A_UT";
      
      public static const KEY_USER_NUM:String = "A_UN";
      
      public static const KEY_ANT_RESPONSE_TYPE:String = "A_RT";
      
      public static const KEY_VIEW_PORT_ON:String = "A_VPO";
      
      public static const KEY_SCENE:String = "L_S";
      
      public static const KEY_ISLAND:String = "L_I";
      
      public static const KEY_TOTAL_PLAYERS:String = "T_P";
      
      public static const KEY_TOTAL_ROOMS:String = "T_R";
      
      public static const KEY_MIGRATIONS:String = "T_M";
      
      public static const KEY_MIGRATIONS_PER_SECOND:String = "MPS";
      
      public static const TRACK_SFS_CONNECT:String = "SFSConnect";
      
      public static const TRACK_SFS_ERROR:String = "SFSError";
      
      public static const TRACK_SFS_GAME_PLAYED:String = "SFSGamePlayed";
      
      private const TIMOUT_DURATION:Number = 6;
      
      public var smartFox:SmartFox = new SmartFox();
      
      public var connected:Signal = new Signal();
      
      public var loggedIn:Signal = new Signal();
      
      public var loginError:Signal = new Signal(SFSEvent);
      
      public var disconnected:Signal = new Signal();
      
      public var joinedRoom:Signal = new Signal(SFSEvent);
      
      public var userEnterRoom:Signal = new Signal(SFSEvent);
      
      public var userExitRoom:Signal = new Signal(SFSEvent);
      
      public var extensionResponse:Signal = new Signal(SFSEvent);
      
      public var roomVarsUpdated:Signal = new Signal(SFSEvent);
      
      public var userVarsUpdated:Signal = new Signal(SFSEvent);
      
      public var adminMessage:Signal = new Signal(String);
      
      public var charUpdated:Signal = new Signal();
      
      private var _uniqueID:String;
      
      public var udpEnabled:Boolean;
      
      public var softCapped:Boolean;
      
      private var _idleTimer:Timer;
      
      private var _statsTimer:Timer;
      
      private var _timeoutTimer:Timer;
      
      private var _networkAvailable:Boolean;
      
      private var _networkMonitored:Boolean;
      
      private var _perfMonitor:PerformanceMonitorSystem;
      
      private var _lookConverter:LookConverter;
      
      public function SmartFoxManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         super.construct();
         monitorNetwork();
         var _loc1_:DataStoreRequest = DataStoreRequest.featureStatusRequest("smartfox_test");
         _loc1_.requestTimeoutMillis = 1000;
         (shellApi.siteProxy as IDataStore2).call(_loc1_,onTestStatus);
      }
      
      override protected function destroy() : void
      {
         shellApi.screenManager.stage.removeEventListener("deactivate",handleDeactivate);
         smartFox.removeEventListener("connection",onSFSConnect);
         smartFox.removeEventListener("connectionLost",onSFSDisconnect);
         smartFox.removeEventListener("connectionAttemptHttp",onSFSConnectHTTP);
         smartFox.removeEventListener("login",onSFSLogin);
         smartFox.removeEventListener("loginError",onSFSLoginError);
         smartFox.removeEventListener("roomJoin",onRoomJoin);
         smartFox.removeEventListener("userEnterRoom",onUserEnterRoom);
         smartFox.removeEventListener("userExitRoom",onUserExitRoom);
         smartFox.removeEventListener("extensionResponse",onExtensionResponse);
         smartFox.removeEventListener("roomVariablesUpdate",onRoomVars);
         smartFox.removeEventListener("userVariablesUpdate",onUserVars);
         super.destroy();
      }
      
      private function monitorNetwork() : void
      {
         _networkAvailable = shellApi.networkAvailable();
         if(shellApi.networkMonitor)
         {
            shellApi.networkMonitor.statusUpdate.add(onNetworkStatus);
            _networkMonitored = true;
         }
      }
      
      private function onNetworkStatus(param1:Boolean) : void
      {
         if(AppConfig.debug)
         {
            trace("   ------------------------------------");
            trace("   [ ... Network Status: " + param1 + " ... ]");
            trace("   ------------------------------------");
            shellApi.log("Network Status: " + param1);
         }
         _networkAvailable = param1;
      }
      
      private function onTestStatus(param1:PopResponse) : void
      {
         if(param1.data)
         {
            if(param1.data.hasOwnProperty("feature_status"))
            {
               if(param1.data.feature_status == "on")
               {
                  if(AppConfig.debug)
                  {
                     trace("   ---------------------------------");
                     trace("   [ ... SmartFox TEST enabled ... ]");
                     trace("   ---------------------------------");
                  }
                  TEST_MODE_ON = true;
                  connect();
               }
            }
         }
      }
      
      public function connect(param1:Boolean = true) : void
      {
         this.softCapped = param1;
         if(!_networkMonitored)
         {
            monitorNetwork();
         }
         _timeoutTimer = new Timer(6 * 1000,1);
         _timeoutTimer.addEventListener("timerComplete",timeoutConnection);
         _timeoutTimer.start();
         if(_networkAvailable)
         {
            shellApi.siteProxy.retrieve(DataStoreRequest.featureStatusRequest("smartfox"),onLiveStatus);
         }
         else
         {
            onSFSLoginError(new SFSEvent("network",{"popupMsg":"Network is not available! Please connect to the internet."}));
         }
      }
      
      private function confirmGatewayConnection() : Boolean
      {
         return true;
      }
      
      private function timeoutConnection(param1:TimerEvent) : void
      {
         shellApi.track("SFSError","login error: timed out");
         onSFSLoginError(new SFSEvent("timeout",{"popupMsg":"Your connection timed out, please try again later."}));
      }
      
      private function onLiveStatus(param1:PopResponse) : void
      {
         if(AppConfig.debug)
         {
            shellApi.log("onLiveStatus: " + param1);
         }
         if(param1.data)
         {
            if(param1.data.hasOwnProperty("feature_status"))
            {
               if(param1.data.feature_status == "on")
               {
                  if(AppConfig.debug)
                  {
                     trace("   ---------------------------------");
                     trace("   [ ... SmartFox LIVE enabled ... ]");
                     trace("   ---------------------------------");
                  }
                  connectSmartFox();
               }
               else
               {
                  onSFSLoginError(new SFSEvent("maint",{"popupMsg":"Server is down for maintenence, please try again later."}));
               }
            }
         }
         else
         {
            if(AppConfig.debug)
            {
               trace("   ----------------------------------");
               trace("   [ ... No feature_status Data ... ]");
               trace("   ----------------------------------");
            }
            shellApi.track("SFSError","feature status NA");
         }
      }
      
      private function connectSmartFox() : void
      {
         var _loc1_:String = null;
         smartFox.useBlueBox = false;
         smartFox.addEventListener("connection",onSFSConnect);
         smartFox.addEventListener("connectionAttemptHttp",onSFSConnectHTTP);
         smartFox.addEventListener("connectionLost",onSFSDisconnect);
         if(PlatformUtils.isMobileOS)
         {
            _loc1_ = shellApi.siteProxy.commData.sfsHost;
         }
         else if(AppConfig.debug || !onLiveSite())
         {
            _loc1_ = "sfs-dev.poptropica.com";
         }
         else
         {
            _loc1_ = "sfs.poptropica.com";
         }
         if(AppConfig.debug)
         {
            shellApi.log("connecting to: " + _loc1_ + ":" + 9933 + " zone: " + AppConfig.multiplayerZone);
            trace("   ---------------------------------");
            trace("   connecting to: " + _loc1_ + ":" + 9933 + " zone: " + AppConfig.multiplayerZone);
            trace("   ---------------------------------");
         }
         smartFox.connect(_loc1_,9933);
      }
      
      private function onLiveSite() : Boolean
      {
         if(AppConfig.applicationUrl.indexOf("www.poptropica.com") >= 0)
         {
            return true;
         }
         if(AppConfig.applicationUrl.indexOf("static.poptropica.com") >= 0)
         {
            return true;
         }
         return false;
      }
      
      protected function onSFSConnect(param1:SFSEvent) : void
      {
         var _loc2_:ISFSObject = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(_timeoutTimer)
         {
            _timeoutTimer.removeEventListener("timerComplete",timeoutConnection);
            _timeoutTimer.stop();
            _timeoutTimer = null;
         }
         if(param1.params.success)
         {
            smartFox.removeEventListener("connection",onSFSConnect);
            smartFox.removeEventListener("connectionAttemptHttp",onSFSConnectHTTP);
            smartFox.addEventListener("login",onSFSLogin);
            smartFox.addEventListener("loginError",onSFSLoginError);
            connected.dispatch();
            shellApi.screenManager.stage.addEventListener("deactivate",handleDeactivate);
            if(AppConfig.debug)
            {
               shellApi.log("connected to " + smartFox.currentIp + ":" + smartFox.currentPort);
            }
            _loc2_ = new SFSObject();
            if(AppConfig.appVersionString)
            {
               _loc2_.putUtfString("V",AppConfig.appVersionString);
            }
            else
            {
               _loc2_.putUtfString("V","DEV");
            }
            _loc2_.putBool("S_CAP",softCapped);
            _loc3_ = "";
            _loc4_ = shellApi.profileManager.active.guid;
            if(_loc4_ != null)
            {
               _loc3_ = _loc4_;
            }
            smartFox.send(new LoginRequest(_loc3_,"",AppConfig.multiplayerZone,_loc2_));
         }
         else
         {
            onSFSLoginError(param1);
         }
      }
      
      protected function onSFSLogin(param1:SFSEvent) : void
      {
         smartFox.removeEventListener("login",onSFSLogin);
         smartFox.removeEventListener("loginError",onSFSLoginError);
         smartFox.addEventListener("roomJoin",onRoomJoin);
         smartFox.addEventListener("userEnterRoom",onUserEnterRoom);
         smartFox.addEventListener("userExitRoom",onUserExitRoom);
         smartFox.addEventListener("extensionResponse",onExtensionResponse);
         smartFox.addEventListener("roomVariablesUpdate",onRoomVars);
         smartFox.addEventListener("userVariablesUpdate",onUserVars);
         smartFox.addEventListener("adminMessage",onAdminMessage);
         if(PlatformUtils.isMobileOS && false)
         {
            smartFox.addEventListener("udpInit",onSFSUdp);
            smartFox.initUDP(new AirUDPManager(),shellApi.siteProxy.commData.sfsHost,9933);
         }
         if(AppConfig.debug)
         {
            shellApi.log("logged into: " + smartFox.currentZone);
            trace("   ---------------------------------");
            trace("   logged into: " + smartFox.currentIp + ":" + smartFox.currentPort + " zone: " + smartFox.currentZone);
            trace("   ---------------------------------");
         }
         if(TEST_MODE_ON)
         {
            idleMe();
         }
         loggedIn.dispatch();
         this.updateCharData();
         shellApi.profileManager.onLookSaved.add(this.updateCharData);
      }
      
      protected function onSFSLoginError(param1:SFSEvent) : void
      {
         if(_timeoutTimer)
         {
            _timeoutTimer.removeEventListener("timerComplete",timeoutConnection);
            _timeoutTimer.stop();
            _timeoutTimer = null;
         }
         if(param1.params.popupMsg == null)
         {
            if(param1.params.errorCode != null)
            {
               switch(param1.params.errorCode)
               {
                  case 1:
                     param1.params.popupMsg = "Could not connect to the server!";
                     break;
                  case 5:
                     param1.params.popupMsg = "The server is full! Please try again later.";
                     break;
                  case 7:
                     param1.params.popupMsg = "The server is full! Please try again later.";
                     break;
                  case 8:
                     param1.params.popupMsg = "Could not connect to the server!";
                     break;
                  case 10:
                     param1.params.popupMsg = "Could not connect to the server!";
                     break;
                  default:
                     param1.params.popupMsg = param1.params.errorMessage;
               }
               shellApi.track("SFSError","login error: code-" + param1.params.errorCode);
               if(AppConfig.debug)
               {
                  shellApi.log("login error: code-" + param1.params.errorCode);
               }
            }
            else
            {
               param1.params.popupMsg = "Could not connect to the server!";
               shellApi.track("SFSError","login error: unknown");
            }
         }
         loginError.dispatch(param1);
      }
      
      public function idleMe(param1:Boolean = true) : void
      {
         if(param1 && !_idleTimer && smartFox.isConnected)
         {
            _idleTimer = new Timer(10000,0);
            _idleTimer.addEventListener("timer",onIdle);
            _idleTimer.start();
            if(AppConfig.debug)
            {
               trace("   ---------------------------------");
               trace("   [ ... SmartFox Idle enabled ... ]");
               trace("   ---------------------------------");
            }
         }
         else if(!param1 && _idleTimer)
         {
            _idleTimer.stop();
            _idleTimer.removeEventListener("timer",getStats);
            _idleTimer = null;
            if(AppConfig.debug)
            {
               trace("   ----------------------------------");
               trace("   [ ... SmartFox Idle disabled ... ]");
               trace("   ----------------------------------");
            }
         }
      }
      
      private function onIdle(param1:TimerEvent) : void
      {
         smartFox.send(new ExtensionRequest("PI"));
      }
      
      protected function onExtensionResponse(param1:SFSEvent) : void
      {
         var _loc2_:ISFSObject = param1.params.params;
         switch(param1.params.cmd)
         {
            case "A_R":
               if(_loc2_.getUtfString("A_RT") == "activate")
               {
                  shellApi.log("SFSAntFarm :: " + _loc2_.getInt("A_N") + " ants activated out of " + _loc2_.getInt("A_UN") + " users.  Total Ants: " + _loc2_.getInt("A_UT"));
               }
               else if(_loc2_.getUtfString("A_RT") == "deactivate")
               {
                  shellApi.log("SFSAntFarm :: " + _loc2_.getInt("A_UN") + " ants cleared.");
               }
               break;
            case "UC":
               charUpdated.dispatch();
               break;
            case "GS":
               shellApi.log(_loc2_.getInt("T_P") + " total players.");
               shellApi.log(_loc2_.getInt("T_R") + " total rooms.",null,false);
               shellApi.log(_loc2_.getInt("T_M") + " total room migrations",null,false);
               shellApi.log(_loc2_.getInt("MPS") + " room migrations per second.",null,false);
               break;
            default:
               extensionResponse.dispatch(param1);
         }
      }
      
      public function updateCharData(param1:LookData = null) : void
      {
         var _loc2_:ISFSObject = null;
         var _loc3_:String = null;
         try
         {
            _loc2_ = new SFSObject();
            if(_lookConverter == null)
            {
               _lookConverter = new LookConverter();
            }
            if(!param1)
            {
               _loc3_ = _lookConverter.getLookStringFromLookData(_lookConverter.lookDataFromPlayerLook(shellApi.profileManager.active.look));
            }
            else
            {
               _loc3_ = _lookConverter.getLookStringFromLookData(param1);
            }
            if(DataUtils.validString(_loc3_))
            {
               _loc2_.putUtfString("char_look",_loc3_);
            }
            if(shellApi.profileManager.active.avatarFirstName != null && shellApi.profileManager.active.avatarLastName != null)
            {
               _loc2_.putUtfString("char_name",shellApi.profileManager.active.avatarFirstName + " " + shellApi.profileManager.active.avatarLastName);
            }
            if(smartFox.isConnected && smartFox.currentZone == AppConfig.multiplayerZone)
            {
               smartFox.send(new ExtensionRequest("UC",_loc2_));
            }
         }
         catch(e:Error)
         {
            trace(this," :: Error :: updateCharData : error message: " + e);
         }
      }
      
      protected function onAdminMessage(param1:SFSEvent) : void
      {
         adminMessage.dispatch(param1.params.message);
      }
      
      protected function onRoomVars(param1:SFSEvent) : void
      {
         roomVarsUpdated.dispatch(param1);
      }
      
      protected function onUserVars(param1:SFSEvent) : void
      {
         userVarsUpdated.dispatch(param1);
      }
      
      protected function onRoomJoin(param1:SFSEvent) : void
      {
         joinedRoom.dispatch(param1);
         if(AppConfig.debug)
         {
            trace("   ---------------------------------");
            trace("   <SFS> Room Joined: " + Room(param1.params.room).name);
            trace("   ---------------------------------");
         }
      }
      
      protected function onUserEnterRoom(param1:SFSEvent) : void
      {
         userEnterRoom.dispatch(param1);
      }
      
      protected function onUserExitRoom(param1:SFSEvent) : void
      {
         userExitRoom.dispatch(param1);
      }
      
      public function leaveRoom() : void
      {
         smartFox.send(new LeaveRoomRequest(smartFox.lastJoinedRoom));
      }
      
      protected function handleDeactivate(param1:Event) : void
      {
         if(smartFox.isConnected && PlatformUtils.isMobileOS)
         {
            disconnect();
         }
      }
      
      public function disconnect() : void
      {
         smartFox.disconnect();
      }
      
      protected function onSFSDisconnect(param1:SFSEvent) : void
      {
         smartFox.removeEventListener("connection",onSFSConnect);
         smartFox.removeEventListener("connectionLost",onSFSDisconnect);
         smartFox.removeEventListener("connectionAttemptHttp",onSFSConnectHTTP);
         smartFox.removeEventListener("login",onSFSLogin);
         smartFox.removeEventListener("loginError",onSFSLoginError);
         smartFox.removeEventListener("roomJoin",onRoomJoin);
         smartFox.removeEventListener("userEnterRoom",onUserEnterRoom);
         smartFox.removeEventListener("userExitRoom",onUserExitRoom);
         smartFox.removeEventListener("extensionResponse",onExtensionResponse);
         smartFox.removeEventListener("roomVariablesUpdate",onRoomVars);
         smartFox.removeEventListener("userVariablesUpdate",onUserVars);
         if(_statsTimer)
         {
            _statsTimer.stop();
            _statsTimer.removeEventListener("timer",getStats);
            _statsTimer = null;
         }
         if(_idleTimer)
         {
            _idleTimer.stop();
            _idleTimer.removeEventListener("timer",getStats);
            _idleTimer = null;
         }
         shellApi.screenManager.stage.removeEventListener("deactivate",handleDeactivate);
         disconnected.dispatch();
         if(AppConfig.debug)
         {
            trace("   --------------------------------");
            trace("   <SFS> Disconnected from smartfox");
            trace("   --------------------------------");
         }
      }
      
      public function getAnts(param1:int = 1) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putInt("A_N",param1);
         smartFox.send(new ExtensionRequest("A_GA",_loc2_));
      }
      
      public function clearAnts() : void
      {
         smartFox.send(new ExtensionRequest("A_CA"));
      }
      
      public function updateLocation() : void
      {
         var _loc1_:ISFSObject = new SFSObject();
         _loc1_.putUtfString("L_S",shellApi.sceneName);
         _loc1_.putUtfString("L_I",shellApi.island);
         smartFox.send(new ExtensionRequest("UL",_loc1_));
      }
      
      public function viewPort(param1:Boolean = true) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putBool("A_VPO",param1);
         smartFox.send(new ExtensionRequest("A_VP",_loc2_));
      }
      
      public function stats(param1:Boolean = false) : void
      {
         if(param1)
         {
            _statsTimer = new Timer(2000,0);
            _statsTimer.addEventListener("timer",getStats);
            _statsTimer.start();
         }
         else
         {
            if(_statsTimer)
            {
               _statsTimer.stop();
               _statsTimer.removeEventListener("timer",getStats);
               _statsTimer = null;
            }
            getStats();
         }
      }
      
      private function getStats(... rest) : void
      {
         smartFox.send(new ExtensionRequest("GS"));
      }
      
      public function get isInRoom() : Boolean
      {
         if(shellApi.smartFox.currentZone == AppConfig.multiplayerZone && shellApi.smartFox.isConnected && !shellApi.smartFox.isJoining)
         {
            return true;
         }
         if(!shellApi.smartFox.isConnected || shellApi.smartFox.currentZone != AppConfig.multiplayerZone)
         {
            disconnected.dispatch();
         }
         return false;
      }
      
      public function set uniqueID(param1:String) : void
      {
         _uniqueID = param1;
      }
      
      protected function onSFSConnectHTTP(param1:SFSEvent) : void
      {
         if(AppConfig.debug)
         {
            trace("<SFS> Socket connectoin failed - attempting to connect via http (bluebox).");
         }
      }
      
      protected function onSFSUdp(param1:SFSEvent) : void
      {
         smartFox.removeEventListener("udpInit",onSFSUdp);
         if(param1.params.success)
         {
            udpEnabled = true;
         }
      }
   }
}

