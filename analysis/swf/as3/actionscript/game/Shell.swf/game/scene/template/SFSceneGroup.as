package game.scene.template
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.User;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.entities.variables.UserVariable;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMovement;
   import game.components.scene.SceneInteraction;
   import game.components.smartFox.SFScenePlayer;
   import game.components.smartFox.SFSceneState;
   import game.components.timeline.Timeline;
   import game.creators.scene.SFSceneEntityCreator;
   import game.data.TimedEvent;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.systems.smartFox.SFSceneObjectSystem;
   import game.systems.smartFox.SFScenePlayerSystem;
   import game.systems.smartFox.SFSceneStateSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.multiplayer.Emotes;
   import game.ui.multiplayer.chat.Chat;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class SFSceneGroup extends Group
   {
      
      public static const GROUP_ID:String = "sfsSceneGroup";
      
      public static var DEBUG:Boolean = false;
      
      public static const SCENE_PUBLIC:String = "S_PUB";
      
      public static const SCENE_PRIVATE:String = "S_PRV";
      
      public static const SCENE_OBSERVED:String = "S_OBV";
      
      public static const CMD_JOIN_SCENE:String = "joinScene";
      
      public static const CMD_PLAYERUPDATE:String = "U";
      
      public static const CMD_PLAYERACTION:String = "A";
      
      public static const CMD_PLAYER_HSHAKE:String = "P_HSK";
      
      public static const CMD_FLASH_STATE:String = "F";
      
      public static const CMD_CHANGE_SCENE:String = "S_CHG";
      
      public static const CMD_GET_CHAT:String = "C";
      
      public static const CMD_GET_MESSAGES:String = "CM";
      
      public static const CMD_GET_REPLIES:String = "CR";
      
      public static const TIMESTAMP_SCENE_CLOCK:String = "T";
      
      public static const TIMESTAMP_PLAYERUPDATE_RECIEVED:String = "R";
      
      public static const TIMESTAMP_PLAYERUPDATE_SENT:String = "t";
      
      public static const UPDATE_FREQUENCY:String = "F";
      
      public static const PRIORITY_PACKET:String = "P";
      
      public static const KEY_ACTION_TYPE:String = "AT";
      
      public static const TYPE_PLAYER_EMOTE:String = "E";
      
      public static const TYPE_PLAYER_CHAT:String = "C";
      
      public static const TYPE_PLAYER_ABILITY:String = "PA";
      
      public static const TYPE_PLAYER_MSG_STRING:String = "MS";
      
      public static const TYPE_PLAYER_SHARED_OBJ:String = "PSO";
      
      public static const TYPE_PLAYER_STATEMENT:String = "S";
      
      public static const TYPE_PLAYER_THINK:String = "T";
      
      public static const TYPE_PLAYER_CANCEL:String = "CA";
      
      public static const TYPE_PLAYER_GAME_ADV:String = "GA";
      
      public static const TYPE_PLAYER_GAME_INV:String = "GI";
      
      public static const KEY_USER_ID:String = "U_ID";
      
      public static const KEY_TARGET_USER_ID:String = "TU_ID";
      
      public static const KEY_MSG:String = "M";
      
      public static const KEY_SUBJECT_INDEX:String = "CS";
      
      public static const KEY_OPTION_INDEX:String = "CI";
      
      public static const KEY_OPTION_TYPE:String = "CT";
      
      public static const KEY_SCENE_CLASS:String = "S_CLS";
      
      public static const KEY_CMD_MSG:String = "C_MSG";
      
      public static const KEY_GEN_OBJECT:String = "G_Obj";
      
      public static const KEY_CHAT_CATEGORY_ID:String = "CC_ID";
      
      public static const KEY_CHAT_MESSAGE_ID:String = "CM_ID";
      
      public static const PREFIX_USER:String = "U_";
      
      public static const USER_CHAR_NAME:String = "char_name";
      
      public static const USER_CHAR_LOOK:String = "char_look";
      
      public var objectRecieved:Signal = new Signal(Object,Entity);
      
      public var updateFrequency:int;
      
      private var _udpEnabled:Boolean;
      
      private var _scene:GameScene;
      
      protected var _mySFPlayer:Entity;
      
      private var _lag:int;
      
      protected var _sfPlayers:Dictionary = new Dictionary();
      
      private var _sfObjects:Vector.<Entity> = new Vector.<Entity>();
      
      private var _sfStateManager:Entity;
      
      private var _sfSceneState:SFSceneState;
      
      private var _sfsSceneEntityCreator:SFSceneEntityCreator;
      
      private var _startTime:Number;
      
      private var _joinTime:Number;
      
      private var _emotesGroup:Emotes;
      
      private var _chatGroup:Chat;
      
      private var _signalHUD:Entity;
      
      private var _leaving:Boolean;
      
      private var _alertUser:Boolean;
      
      private var _softCapped:*;
      
      public function SFSceneGroup(param1:Boolean = false, param2:Boolean = true, param3:* = true, param4:Number = 0, param5:Number = 0, param6:int = 0)
      {
         super();
         this.id = "sfsSceneGroup";
         DEBUG = param1;
         _startTime = param4;
         _joinTime = param5;
         _alertUser = param2;
         _softCapped = param3;
         _sfsSceneEntityCreator = new SFSceneEntityCreator();
         param6 = param6;
      }
      
      override public function added() : void
      {
         _scene = this.parent as GameScene;
         addSystem(new SFSceneStateSystem(this),2);
         addSystem(new SFSceneObjectSystem(),3);
         addSystem(new SFScenePlayerSystem(this),3);
         _sfStateManager = new Entity();
         _sfSceneState = new SFSceneState();
         _sfStateManager.add(_sfSceneState);
         this.addEntity(_sfStateManager);
         shellApi.smartFoxManager.loginError.add(onLoginError);
         if(!shellApi.smartFox.isConnected)
         {
            shellApi.smartFoxManager.connect(_softCapped);
            shellApi.smartFoxManager.loggedIn.addOnce(verifyCharData);
         }
         else if(shellApi.smartFox.currentZone != AppConfig.multiplayerZone)
         {
            shellApi.smartFoxManager.loggedIn.addOnce(verifyCharData);
         }
         else if(AppConfig.multiplayerZone)
         {
            verifyCharData();
         }
         shellApi.loadFile(shellApi.assetPrefix + "scenes/hub/arcade/signal/signal.swf",setupSignalHUD);
      }
      
      private function setupSignalHUD(param1:MovieClip) : void
      {
         _scene.overlayContainer.addChild(param1);
         _signalHUD = EntityUtils.createSpatialEntity(this,param1["signalStrength"],_scene.overlayContainer);
         TimelineUtils.convertClip(param1["signalStrength"],this,_signalHUD,null,false);
         var _loc2_:Spatial = _signalHUD.get(Spatial);
         _loc2_.y = shellApi.camera.viewportHeight - _loc2_.height * 0.35;
         Display(_signalHUD.get(Display)).visible = false;
      }
      
      public function updateSignalHUD(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(_signalHUD)
         {
            _loc2_ = Math.ceil(param1 * 5);
            Timeline(_signalHUD.get(Timeline)).gotoAndStop(_loc2_ - 1);
            if(_loc2_ <= 3)
            {
               if(_alertUser)
               {
                  Display(_signalHUD.get(Display)).visible = true;
               }
            }
            else if(_loc2_ >= 4 && Boolean(Display(_signalHUD.get(Display)).visible))
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(3,1,hideSignalHud));
            }
         }
      }
      
      private function hideSignalHud(... rest) : void
      {
         Display(_signalHUD.get(Display)).visible = false;
      }
      
      private function onLoginError(param1:SFSEvent) : void
      {
         var _loc2_:ConfirmationDialogBox = null;
         shellApi.log("SFS LOGIN ERROR: " + param1.params.popupMsg);
         if(_alertUser)
         {
            _loc2_ = this.addChildGroup(new ConfirmationDialogBox(1,param1.params.popupMsg)) as ConfirmationDialogBox;
            _loc2_.darkenBackground = true;
            _loc2_.pauseParent = true;
            _loc2_.init(_scene.overlayContainer);
         }
         if(shellApi.smartFox.isConnected)
         {
            shellApi.smartFoxManager.disconnect();
         }
      }
      
      protected function verifyCharData() : void
      {
         var _loc1_:User = shellApi.smartFox.mySelf;
         if(_loc1_.getVariable("char_look") == null)
         {
            shellApi.smartFoxManager.charUpdated.addOnce(joinSFScene);
            shellApi.smartFoxManager.updateCharData();
            if(AppConfig.debug)
            {
               trace("   ---------------------------------");
               trace("   updating character info ...");
               trace("   ---------------------------------");
            }
         }
         else
         {
            joinSFScene();
         }
      }
      
      protected function setupSFScene(param1:ISFSObject = null) : void
      {
         _emotesGroup = this.addChildGroup(new Emotes(this)) as Emotes;
         _chatGroup = this.addChildGroup(new Chat(this)) as Chat;
         createPlayer(shellApi.smartFox.mySelf);
      }
      
      public function createPlayer(param1:User, param2:ISFSObject = null) : Entity
      {
         if(param1)
         {
            if(param1.isItMe)
            {
               _mySFPlayer = _sfPlayers[param1.name] = _sfsSceneEntityCreator.createSFPlayerEntity(_scene,param1,null,param2,setupPlayer);
            }
            else
            {
               _sfPlayers[param1.name] = _sfsSceneEntityCreator.createSFPlayerEntity(_scene,param1,null,param2,setupCharacter);
            }
            return _sfPlayers[param1.name];
         }
         return null;
      }
      
      public function setupCharacter(param1:Entity) : void
      {
         var _loc3_:CharacterGroup = this.parent.getGroupById("characterGroup") as CharacterGroup;
         _loc3_.addFSM(param1);
         var _loc2_:SceneInteraction = param1.get(SceneInteraction);
         _loc2_.reached.add(chatPlayer);
         _loc2_.minTargetDelta = new Point(200,200);
         _loc2_.offsetX = 0;
         _loc2_.offsetY = 0;
         _loc2_.triggered.add(checkApproach);
         Sleep(param1.get(Sleep)).sleeping = false;
         Sleep(param1.get(Sleep)).ignoreOffscreenSleep = true;
      }
      
      private function checkApproach(param1:Entity, param2:Entity) : void
      {
         var _loc3_:SceneInteraction = param2.get(SceneInteraction);
         if(EntityUtils.distanceBetween(param1,param2) <= 200)
         {
            _loc3_.approach = false;
            _loc3_.reached.dispatch(param1,param2);
         }
         else
         {
            _loc3_.approach = true;
         }
      }
      
      public function setupPlayer(param1:Entity) : void
      {
         setupCharacter(param1);
         if(!SFSceneGroup.DEBUG)
         {
            Sleep(param1.get(Sleep)).sleeping = true;
            CharacterMovement(param1.get(CharacterMovement)).active = false;
            CharUtils.freeze(param1);
            Spatial(param1.get(Spatial)).x = -300;
         }
         else
         {
            EntityUtils.visible(param1,true);
         }
      }
      
      private function chatPlayer(param1:Entity, param2:Entity) : void
      {
         if(!SFScenePlayer(param2.get(SFScenePlayer)).do_not_disturb)
         {
            _chatGroup.openChat(param2);
         }
         else
         {
            Dialog(param2.get(Dialog)).allowOverwrite = true;
            Dialog(param2.get(Dialog)).say("I\'m busy right now.");
         }
      }
      
      private function greetPlayer(param1:Entity, param2:Entity) : void
      {
         var _loc3_:String = null;
         var _loc5_:User = SFScenePlayer(param2.get(SFScenePlayer)).user;
         if(_loc5_.getVariable("char_name") != null)
         {
            _loc3_ = "Hello there, " + _loc5_.getVariable("char_name").getStringValue() + "!";
         }
         else
         {
            _loc3_ = "Hello there!";
         }
         var _loc4_:ISFSObject = new SFSObject();
         _loc4_.putInt("TU_ID",_loc5_.id);
         _loc4_.putUtfString("AT","MS");
         _loc4_.putUtfString("M",_loc3_);
         if(inSFScene)
         {
            shellApi.smartFox.send(new ExtensionRequest("A",stampObj(_loc4_),shellApi.smartFox.lastJoinedRoom));
         }
      }
      
      private function changeScene(param1:ISFSObject) : void
      {
         var _loc2_:Class = ClassUtils.getClassByName(param1.getUtfString("S_CLS"));
         shellApi.loadScene(_loc2_);
      }
      
      public function shareObject(param1:Object, param2:Entity = null) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ISFSObject = new SFSObject();
         _loc3_.putUtfString("AT","PSO");
         _loc3_.putSFSObject("G_Obj",SFSObject.newFromObject(param1));
         if(param2)
         {
            _loc4_ = int(SFScenePlayer(param2.get(SFScenePlayer)).user.id);
            _loc3_.putInt("TU_ID",_loc4_);
         }
         if(inSFScene)
         {
            shellApi.smartFox.send(new ExtensionRequest("A",stampObj(_loc3_),shellApi.smartFox.lastJoinedRoom));
         }
      }
      
      private function receiveObject(param1:ISFSObject) : void
      {
      }
      
      public function handshakePlayer(param1:Entity) : void
      {
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putInt("TU_ID",SFScenePlayer(param1.get(SFScenePlayer)).user.id);
         if(inSFScene)
         {
            shellApi.smartFox.send(new ExtensionRequest("P_HSK",_loc2_,shellApi.smartFox.lastJoinedRoom));
         }
      }
      
      public function inviteToGame(param1:ISFSObject) : void
      {
         if(inSFScene)
         {
            shellApi.smartFox.send(new ExtensionRequest("A",stampObj(param1),shellApi.smartFox.lastJoinedRoom));
         }
      }
      
      public function removePlayer(param1:User) : void
      {
         var _loc2_:SFScenePlayer = null;
         var _loc4_:Entity = _sfPlayers[param1.name];
         if(_loc4_)
         {
            _loc2_ = _loc4_.get(SFScenePlayer);
            if(_loc2_.spatial_debug)
            {
               this.removeEntity(_loc2_.spatial_debug);
            }
         }
         if(AppConfig.debug)
         {
            trace("   ---------------------------------");
            trace("   [ ... SFSceneEntity Removed ... ]");
            trace("   ---------------------------------");
         }
         for each(var _loc3_:ISFSObject in _sfSceneState.state_queue)
         {
            _loc3_.removeElement("U_" + param1.name);
         }
         this.removeEntity(_loc4_);
         delete _sfPlayers[param1.name];
      }
      
      protected function joinSFScene() : void
      {
         var _loc1_:User = shellApi.smartFox.mySelf;
         if(_loc1_.getVariable("char_look") == null)
         {
            shellApi.smartFoxManager.updateCharData();
         }
         shellApi.smartFox.addEventListener("roomJoin",onSFSRoomJoin);
         shellApi.smartFox.addEventListener("extensionResponse",onSFSExtension);
         shellApi.smartFox.addEventListener("userVariablesUpdate",onUserVarUpdate);
         shellApi.smartFoxManager.disconnected.addOnce(onDisconnect);
         var _loc2_:ISFSObject = new SFSObject();
         _loc2_.putUtfString("type","S_PUB");
         _loc2_.putUtfString("island",_scene.shellApi.island);
         _loc2_.putUtfString("scene",_scene.shellApi.sceneName);
         shellApi.smartFox.send(new ExtensionRequest("joinScene",_loc2_));
         if(AppConfig.debug)
         {
            trace("   ---------------------------");
            trace("   joining SFScene ...");
            trace("   ---------------------------");
         }
      }
      
      protected function onSFSRoomJoin(param1:SFSEvent) : void
      {
         shellApi.smartFox.removeEventListener("roomJoin",onSFSRoomJoin);
         setupSFScene();
         shellApi.smartFox.send(new ExtensionRequest("F",null,shellApi.smartFox.lastJoinedRoom));
         shellApi.smartFox.addEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.addEventListener("userExitRoom",onSFSUserExit);
         shellApi.smartFoxManager.adminMessage.add(onAdminMessage);
         if(AppConfig.debug)
         {
            trace("   --------------------------");
            trace("   [ ... Joined " + shellApi.smartFox.lastJoinedRoom.name + " ... ]");
            trace("   --------------------------");
         }
      }
      
      protected function onSFSUserEnter(param1:SFSEvent) : void
      {
         createPlayer(param1.params.user);
      }
      
      protected function onSFSUserExit(param1:SFSEvent) : void
      {
         removePlayer(param1.params.user);
      }
      
      private function onDisconnect() : void
      {
         var _loc3_:Entity = null;
         var _loc1_:SFScenePlayer = null;
         for(var _loc2_:String in _sfPlayers)
         {
            _loc3_ = _sfPlayers[_loc2_];
            if(_loc3_)
            {
               _loc1_ = _loc3_.get(SFScenePlayer);
               if(_loc1_.spatial_debug)
               {
                  this.removeEntity(_loc1_.spatial_debug);
               }
               this.removeEntity(_loc3_);
               delete _sfPlayers[_loc2_];
            }
            else
            {
               trace(this," :: Error :: onDisconnect : entity was ot found for key: " + _loc2_);
            }
         }
         if(_emotesGroup)
         {
            this.removeGroup(_emotesGroup);
         }
      }
      
      protected function onSFSExtension(param1:SFSEvent) : void
      {
         var _loc2_:ISFSObject = null;
         var _loc6_:ISFSObject = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         switch(param1.params.cmd)
         {
            case "U":
               _sfSceneState.state_queue.push(param1.params.params);
               _loc2_ = param1.params.params;
               _loc6_ = _loc2_.getSFSObject("U_" + shellApi.smartFox.mySelf.name);
               if(_loc6_)
               {
                  if(_loc6_.size() > 0)
                  {
                     _loc4_ = _loc6_.getLong("t");
                     _loc3_ = _loc6_.getLong("R");
                     _loc5_ = _loc2_.getLong("T");
                     _lag = getTimer() - startTime + joinTime - _loc4_ - (_loc5_ - _loc3_);
                  }
               }
               break;
            case "A":
               _sfSceneState.action_queue.push(param1.params.params);
               break;
            case "S_CHG":
               changeScene(param1.params.params);
               break;
            case "T":
               _startTime = getTimer();
               _joinTime = ISFSObject(param1.params.params).getLong("T");
               updateFrequency = ISFSObject(param1.params.params).getInt("F");
         }
      }
      
      protected function onUserVarUpdate(param1:SFSEvent) : void
      {
         var _loc3_:UserVariable = null;
         var _loc2_:LookData = null;
         var _loc4_:Entity = getSFPlayerByUsername(param1.params.user.name);
         if(_loc4_)
         {
            _loc3_ = param1.params.user.getVariable("char_look");
            _loc2_ = new LookConverter().lookDataFromLookString(_loc3_.getStringValue());
            SkinUtils.applyLook(_loc4_,_loc2_);
         }
      }
      
      protected function onAdminMessage(param1:String) : void
      {
         var _loc2_:ConfirmationDialogBox = this.addChildGroup(new ConfirmationDialogBox(1,param1)) as ConfirmationDialogBox;
         _loc2_.darkenBackground = true;
         _loc2_.pauseParent = true;
         _loc2_.init(_scene.overlayContainer);
      }
      
      public function stampObj(param1:ISFSObject) : ISFSObject
      {
         param1.putLong("t",getTimer() - this.startTime + this.joinTime);
         return param1;
      }
      
      public function allSFPlayers() : Vector.<Entity>
      {
         var _loc1_:Vector.<Entity> = new Vector.<Entity>();
         for(var _loc2_:Object in _sfPlayers)
         {
            _loc1_.push(_sfPlayers[_loc2_]);
         }
         return _loc1_;
      }
      
      public function getSFPlayerByUsername(param1:String) : Entity
      {
         return _sfPlayers[param1];
      }
      
      public function get mySFPlayer() : Entity
      {
         return _mySFPlayer;
      }
      
      public function get inSFScene() : Boolean
      {
         if(shellApi.smartFox.currentZone == AppConfig.multiplayerZone && shellApi.smartFox.isConnected && !shellApi.smartFox.isJoining && shellApi.smartFox.lastJoinedRoom.containsVariable("type") && !_leaving)
         {
            return true;
         }
         if(AppConfig.debug)
         {
            trace("shellApi.smartFox.currentZone: " + shellApi.smartFox.currentZone);
            trace("shellApi.smartFox.isConnected: " + shellApi.smartFox.isConnected);
            trace("shellApi.smartFox.isJoining: " + shellApi.smartFox.isJoining);
            trace("shellApi.smartFox.lastJoinedRoom.containsVariable(type): " + shellApi.smartFox.lastJoinedRoom.containsVariable("type"));
            trace("_leaving: " + _leaving);
         }
         if(!shellApi.smartFox.isConnected || shellApi.smartFox.currentZone != AppConfig.multiplayerZone)
         {
            shellApi.smartFoxManager.disconnected.dispatch();
         }
         return false;
      }
      
      public function set leaving(param1:Boolean) : void
      {
         _leaving = param1;
      }
      
      public function get lag() : int
      {
         return _lag;
      }
      
      public function get udpEnabled() : Boolean
      {
         return _udpEnabled;
      }
      
      override public function destroy() : void
      {
         shellApi.smartFox.removeEventListener("extensionResponse",onSFSExtension);
         shellApi.smartFox.removeEventListener("userEnterRoom",onSFSUserEnter);
         shellApi.smartFox.removeEventListener("userExitRoom",onSFSUserExit);
         shellApi.smartFox.removeEventListener("userVariablesUpdate",onUserVarUpdate);
         shellApi.smartFox.removeEventListener("roomJoin",onSFSRoomJoin);
         shellApi.smartFoxManager.loggedIn.remove(verifyCharData);
         shellApi.smartFoxManager.loginError.remove(onLoginError);
         shellApi.smartFoxManager.charUpdated.remove(joinSFScene);
         shellApi.smartFoxManager.disconnected.remove(onDisconnect);
         shellApi.smartFoxManager.adminMessage.remove(onAdminMessage);
         _sfPlayers = null;
         _mySFPlayer = null;
         _scene = null;
         _sfSceneState = null;
         this.removeEntity(_sfStateManager);
         _sfStateManager = null;
         _sfObjects = null;
         super.destroy();
      }
      
      public function testDB() : void
      {
         var _loc1_:ISFSObject = new SFSObject();
         _loc1_.putInt("CM_ID",34);
         shellApi.smartFox.send(new ExtensionRequest("CR",_loc1_,shellApi.smartFox.lastJoinedRoom));
      }
      
      public function openChat() : void
      {
         _chatGroup.openChat(_mySFPlayer);
      }
      
      public function get startTime() : Number
      {
         return _startTime;
      }
      
      public function get joinTime() : Number
      {
         return _joinTime;
      }
      
      public function get scene() : GameScene
      {
         return _scene;
      }
      
      public function get emotes() : Emotes
      {
         return _emotesGroup;
      }
      
      public function get chat() : Chat
      {
         return _chatGroup;
      }
   }
}

