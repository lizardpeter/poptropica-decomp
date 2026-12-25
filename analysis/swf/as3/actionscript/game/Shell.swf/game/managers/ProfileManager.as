package game.managers
{
   import com.poptropica.AppConfig;
   import engine.Manager;
   import engine.util.Command;
   import flash.filesystem.File;
   import flash.filesystem.FileStream;
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.data.PlayerLocation;
   import game.data.bundles.BundleData;
   import game.data.character.LookData;
   import game.data.character.PlayerLook;
   import game.data.comm.PopResponse;
   import game.data.dlc.DLCContentData;
   import game.data.dlc.DLCFileData;
   import game.data.profile.GlobalData;
   import game.data.profile.MembershipStatus;
   import game.data.profile.ProfileData;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.util.DataUtils;
   import game.util.GUID;
   import game.util.PlatformUtils;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class ProfileManager extends Manager
   {
      
      public static const CURRENT_PROFILE_VERSION:String = "1.3";
      
      public static const MAKE_ACTIVE:Boolean = true;
      
      public static const DONT_MAKE_ACTIVE:Boolean = false;
      
      public static const DEFAULT_MUSIC_VOLUME:Number = 0.5;
      
      public static const DEFAULT_SFX_VOLUME:Number = 0.5;
      
      public static const LANGUAGE_EN:uint = 0;
      
      public static const LANGUAGE_FR:uint = 1;
      
      public static const LANGUAGE_ES:uint = 2;
      
      public static const LANGUAGE_PT:uint = 3;
      
      public static const LANGUAGE_BR:uint = 4;
      
      public static const MAX_CLOSET_LOOKS:int = 30;
      
      public const defaultProfileId:String = "default1";
      
      public var onLookSaved:Signal;
      
      public var buildingProfile:Boolean = false;
      
      private var _profilesEncoded:ByteArray = new ByteArray();
      
      private var _profiles:Dictionary = new Dictionary();
      
      private var _active:ProfileData;
      
      private var _globalData:GlobalData;
      
      private var _globalDataEncoded:ByteArray = new ByteArray();
      
      public function ProfileManager()
      {
         super();
         registerClassAlias("game.data.profile.Profile",ProfileData);
         registerClassAlias("game.data.character.PlayerLook",PlayerLook);
         registerClassAlias("game.data.profile.MembershipStatus",MembershipStatus);
         registerClassAlias("game.data.dlc.DLCContentData",DLCContentData);
         registerClassAlias("game.data.profile.GlobalData",GlobalData);
         registerClassAlias("game.data.dlc.DLCFileData",DLCFileData);
         registerClassAlias("game.data.bundles.BundleData",BundleData);
         registerClassAlias("game.data.PlayerLocation",PlayerLocation);
         onLookSaved = new Signal(LookData);
      }
      
      public static function languageCodeForLanguageTag(param1:String) : uint
      {
         return 0;
      }
      
      public static function languageCodeToString(param1:uint) : String
      {
         switch(param1)
         {
            case "en":
               return "en";
            case "es":
               return "es";
            case "fr":
               return "fr";
            case "pt":
               return "pt";
            case "br":
               return "br";
            default:
               return "";
         }
      }
      
      override protected function construct() : void
      {
         super.construct();
         if(shellApi.getManager(LongTermMemoryManager))
         {
            this.getLongTermMemoryManager(shellApi.getManager(LongTermMemoryManager));
         }
         else
         {
            shellApi.managerAdded.add(this.getLongTermMemoryManager);
         }
      }
      
      private function getLongTermMemoryManager(param1:Manager) : void
      {
         if(param1 is LongTermMemoryManager)
         {
            shellApi.managerAdded.remove(this.getLongTermMemoryManager);
            this.restore();
         }
      }
      
      public function create(param1:String, param2:Boolean = false) : ProfileData
      {
         var _loc3_:ProfileData = new ProfileData(param1);
         add(_loc3_,param2);
         save();
         return _loc3_;
      }
      
      public function clear(param1:String = null) : void
      {
         LongTermMemoryManager(shellApi.getManager(LongTermMemoryManager)).clear();
         if(param1 == null)
         {
            this._profiles = new Dictionary();
            create("default1",true);
         }
         else
         {
            create(param1,true);
         }
      }
      
      public function add(param1:ProfileData, param2:Boolean = false) : void
      {
         _profiles[param1.login] = param1;
         if(param2)
         {
            _active = param1;
         }
      }
      
      public function remove(param1:ProfileData) : void
      {
         if(_profiles[param1.login])
         {
            delete _profiles[param1.login];
            if(_active == param1)
            {
               _active = null;
            }
            save();
         }
      }
      
      public function cloneProfile(param1:String, param2:String, param3:Boolean = false) : void
      {
         var _loc4_:ProfileData = getProfile(param1);
         if(_loc4_)
         {
            _loc4_.login = param2;
            add(_loc4_,param3);
            save();
            return;
         }
         throw new Error("Can\'t clone profile data for " + param1 + " because it doesn\'t exist");
      }
      
      public function getProfile(param1:String) : ProfileData
      {
         var _loc2_:ProfileData = _profiles[param1];
         if(_loc2_ == null)
         {
            trace("ProfileManager :: ProfileData " + param1 + " does not exist.");
         }
         return _loc2_;
      }
      
      private function restore() : void
      {
         var _loc4_:LongTermMemoryManager = LongTermMemoryManager(shellApi.getManager(LongTermMemoryManager));
         var _loc2_:ByteArray = _loc4_.data("globalData") as ByteArray;
         if(_loc2_ != null && _loc2_.length > 0)
         {
            _loc2_.position = 0;
            _globalData = _loc2_.readObject();
         }
         else if(AppConfig.mobile)
         {
            recoverGlobalDataBackup();
         }
         if(_globalData == null)
         {
            _globalData = new GlobalData();
            _globalData.dlc = new Dictionary();
            _globalData.dlcFiles = new Dictionary();
            _globalData.appVersions = [];
            saveGlobalData();
         }
         var _loc1_:ByteArray = _loc4_.data("profiles") as ByteArray;
         if(_loc1_ != null)
         {
            _loc1_.position = 0;
            _profiles = _loc1_.readObject();
         }
         else if(AppConfig.mobile)
         {
            recoverBackup();
         }
         if(_globalData.lastLogin != null && _profiles[_globalData.lastLogin] != null)
         {
            _active = _profiles[_globalData.lastLogin];
         }
         else
         {
            for each(var _loc3_:ProfileData in _profiles)
            {
               _active = _loc3_;
               _globalData.lastLogin = _active.login;
               saveGlobalData();
            }
         }
         if(_active != null)
         {
            if(_active.guid == null)
            {
               _active.guid = GUID.create();
               saveGlobalData();
            }
         }
         if(_active == null)
         {
            create("default1",true);
         }
      }
      
      public function save() : void
      {
         if(!buildingProfile)
         {
            _profilesEncoded.position = 0;
            _profilesEncoded.writeObject(_profiles);
            LongTermMemoryManager(shellApi.getManager(LongTermMemoryManager)).save("profiles",_profilesEncoded);
            if(!PlatformUtils.isDesktop)
            {
               saveBackup();
            }
         }
      }
      
      public function saveGlobalData() : void
      {
         _globalDataEncoded.position = 0;
         _globalDataEncoded.writeObject(_globalData);
         LongTermMemoryManager(shellApi.getManager(LongTermMemoryManager)).save("globalData",_globalDataEncoded);
         if(!PlatformUtils.isDesktop)
         {
            saveGlobalDataBackup();
         }
      }
      
      public function checkForProfile(param1:String) : Boolean
      {
         return _profiles[param1] != null;
      }
      
      public function upgradeProfile(param1:ProfileData) : void
      {
         if(param1)
         {
            if(!param1.profileVersion)
            {
               param1.profileVersion = "0";
            }
            param1.assertUserFields();
            if(param1.photos == null)
            {
               param1.photos = new Dictionary();
            }
            while(param1.profileVersion < "1.3")
            {
               switch(param1.profileVersion)
               {
                  case "0":
                     moveLooseUserFields(param1.userFields);
                     param1.profileVersion = "1.1";
                     break;
                  case "1.1":
                     convertBundleData(param1);
                     param1.profileVersion = "1.2";
                     break;
                  case "1.2":
                     updateLastSceneDict(param1);
                     param1.profileVersion = "1.3";
               }
            }
            param1.profileVersion = "1.3";
         }
      }
      
      private function moveLooseUserFields(param1:Dictionary) : void
      {
         for(var _loc2_:String in param1)
         {
            switch(_loc2_)
            {
               case "TribalNpcs":
               case "TribalRanks":
               case "last_poptropolis_match":
                  moveGlobalFieldToIsland(param1,_loc2_,"poptropolis");
                  break;
               case "damage":
               case "gunLevel":
               case "activeWeapon":
                  moveGlobalFieldToIsland(param1,_loc2_,"virusHunter");
            }
         }
      }
      
      private function moveGlobalFieldToIsland(param1:Dictionary, param2:String, param3:String) : void
      {
         if(!(param3 in param1))
         {
            param1[param3] = new Dictionary();
         }
         param1[param3][param2] = param1[param2];
         delete param1[param2];
      }
      
      private function convertBundleData(param1:ProfileData) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < param1.bundlesOwned.length)
         {
            if(param1.bundlesOwned[_loc3_] is BundleData)
            {
               _loc2_.push(BundleData(param1.bundlesOwned[_loc3_]).id);
            }
            else
            {
               _loc2_.push(String(param1.bundlesOwned[_loc3_]));
            }
            _loc3_++;
         }
         param1.bundlesOwned = _loc2_;
      }
      
      private function updateLastSceneDict(param1:ProfileData) : void
      {
         var _loc4_:String = null;
         var _loc5_:PlayerLocation = null;
         var _loc2_:Dictionary = new Dictionary();
         if(param1.lastScene)
         {
            trace(param1.avatarName,"Last scene dict is NOT null");
            for(var _loc3_:String in param1.lastScene)
            {
               trace("Last island/scene of",_loc3_);
               if(param1.lastScene[_loc3_] is String)
               {
                  trace(param1.lastScene[_loc3_],"is String");
                  _loc4_ = param1.lastScene[_loc3_];
                  _loc5_ = new PlayerLocation();
                  _loc5_.type = _loc4_.indexOf(".") > -1 ? 2 : 1;
                  _loc5_.island = _loc3_;
                  _loc5_.scene = _loc4_;
                  _loc2_[_loc3_] = _loc5_;
               }
               else if(param1.lastScene[_loc3_] is PlayerLocation)
               {
                  trace(param1.lastScene[_loc3_],"is PlayerLocation");
                  _loc2_[_loc3_] = param1.lastScene[_loc3_];
               }
               else if(param1.lastScene[_loc3_] is Object)
               {
                  trace(param1.lastScene[_loc3_],"is Object");
               }
               else
               {
                  trace("ProfileManager::updateLastSceneDict() WARNING found an unknown data type in profile.lastScene[" + _loc3_ + "]");
               }
            }
         }
         else
         {
            trace(param1.avatarName,"Last scene dict is null");
         }
         param1.lastScene = _loc2_;
      }
      
      private function saveBackup() : void
      {
         var _loc1_:File = null;
         var _loc2_:FileStream = null;
         try
         {
            _loc1_ = File.applicationStorageDirectory.resolvePath("profiles");
            _loc2_ = new FileStream();
            _loc2_.open(_loc1_,"write");
            _loc2_.writeBytes(_profilesEncoded);
            _loc2_.close();
            trace("ProfileManager :: backup saved.");
         }
         catch(e:Error)
         {
            trace("ProfileManager :: save backup error : " + e);
         }
      }
      
      private function saveGlobalDataBackup() : void
      {
         var _loc1_:File = File.applicationStorageDirectory.resolvePath("globalData");
         var _loc2_:FileStream = new FileStream();
         try
         {
            _loc2_.open(_loc1_,"write");
            _loc2_.writeBytes(_globalDataEncoded);
            _loc2_.close();
            trace("ProfileManager :: backup saved.");
         }
         catch(e:Error)
         {
            trace("ProfileManager :: save backup error : " + e);
         }
      }
      
      private function recoverBackup() : void
      {
         var _loc1_:File = null;
         var _loc2_:FileStream = null;
         if(File.applicationStorageDirectory)
         {
            _loc1_ = File.applicationStorageDirectory.resolvePath("profiles");
            trace("ProfileManager :: application storage file : " + _loc1_ + " File.applicationStorageDirectory : " + File.applicationStorageDirectory);
            if(_loc1_)
            {
               if(_loc1_.exists)
               {
                  _loc2_ = new FileStream();
                  _loc2_.open(_loc1_,"read");
                  _loc2_.readBytes(_profilesEncoded);
                  _profilesEncoded.position = 0;
                  _profiles = _profilesEncoded.readObject();
                  LongTermMemoryManager(shellApi.getManager(LongTermMemoryManager)).save("profiles",_profilesEncoded);
                  _loc2_.close();
               }
            }
         }
         else
         {
            trace("ProfileManager :: File.applicationStorageDirectory null");
         }
      }
      
      private function recoverGlobalDataBackup() : void
      {
         var _loc1_:File = null;
         var _loc2_:FileStream = null;
         if(File.applicationStorageDirectory)
         {
            _loc1_ = File.applicationStorageDirectory.resolvePath("globalData");
            trace("ProfileManager :: application storage file : " + _loc1_ + " File.applicationStorageDirectory : " + File.applicationStorageDirectory);
            if(_loc1_)
            {
               if(_loc1_.exists)
               {
                  _loc2_ = new FileStream();
                  _loc2_.open(_loc1_,"read");
                  _loc2_.readBytes(_globalDataEncoded);
                  _globalDataEncoded.position = 0;
                  _globalData = _globalDataEncoded.readObject();
                  LongTermMemoryManager(shellApi.getManager(LongTermMemoryManager)).save("globalData",_globalDataEncoded);
                  _loc2_.close();
               }
            }
         }
         else
         {
            trace("ProfileManager :: File.applicationStorageDirectory null");
         }
      }
      
      public function get inventoryType() : String
      {
         return _active.inventoryType;
      }
      
      public function set inventoryType(param1:String) : void
      {
         _active.inventoryType = param1;
      }
      
      public function get inventorySubType() : String
      {
         return _active.inventorySubType;
      }
      
      public function set inventorySubType(param1:String) : void
      {
         _active.inventorySubType = param1;
      }
      
      public function get active() : ProfileData
      {
         return _active;
      }
      
      public function get dlc() : Dictionary
      {
         return _active.dlc;
      }
      
      public function set activeLogin(param1:String) : void
      {
         var _loc2_:ProfileData = _profiles[param1];
         if(_loc2_)
         {
            _active = _loc2_;
            trace("check to see if profile needs upgrade");
            upgradeProfile(_active);
            _globalData.lastLogin = _active.login;
            saveGlobalData();
         }
      }
      
      public function updateLogin(param1:String, param2:String) : void
      {
         var _loc3_:ProfileData = null;
         if(param1 != param2)
         {
            _loc3_ = _profiles[param1];
            if(_loc3_ != null)
            {
               _loc3_.login = param2;
               _profiles[param2] = _loc3_;
               delete _profiles[param1];
               if(_active == _loc3_)
               {
                  _globalData.lastLogin = _active.login;
                  saveGlobalData();
               }
            }
         }
      }
      
      public function setDialogSpeedByAge(param1:ProfileData = null) : void
      {
         if(param1 == null)
         {
            param1 = this.active;
         }
         if(param1.age < 10)
         {
            param1.dialogSpeed = 3;
         }
         else if(param1.age < 13)
         {
            param1.dialogSpeed = Utils.fromDecimal(0.5,0.5,3);
         }
         else
         {
            param1.dialogSpeed = Utils.fromDecimal(0.25,0.5,3);
         }
      }
      
      public function updateCredits(param1:Function = null) : void
      {
         if(!AppConfig.mobile)
         {
            (shellApi.siteProxy as IDataStore2).call(DataStoreRequest.playerCreditsRetrievalRequest(),Command.create(handleCreditUpdate,param1));
         }
         else
         {
            trace("ProfileManager :: updateCredits() : Don\'t retrieve credit data on this platform ");
         }
      }
      
      private function handleCreditUpdate(param1:PopResponse, param2:Function = null) : void
      {
         var _loc3_:Number = NaN;
         if(param1.succeeded)
         {
            if(param1.data.credits)
            {
               _loc3_ = DataUtils.getNumber(param1.data.credits);
               if(!isNaN(_loc3_) && _loc3_ >= 0 && _loc3_ <= 999999)
               {
                  shellApi.profileManager.active.credits = _loc3_;
                  trace("ProfileManager :: updateCredits() :  Credits updated for current profile to: " + _loc3_);
               }
               else
               {
                  trace("ProfileManager :: updateCredits() :  Error parsing credits");
               }
            }
         }
         else
         {
            trace("ProfileManager :: updateCredits() : Credit update failed");
         }
         if(Boolean(param2))
         {
            param2();
         }
      }
      
      public function get profiles() : Dictionary
      {
         return _profiles;
      }
      
      public function get globalData() : GlobalData
      {
         return _globalData;
      }
   }
}

