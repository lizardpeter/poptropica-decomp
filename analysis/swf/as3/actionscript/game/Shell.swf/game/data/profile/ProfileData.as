package game.data.profile
{
   import flash.utils.Dictionary;
   import game.data.character.PlayerLook;
   import game.util.DataUtils;
   import game.util.GUID;
   import org.osflash.signals.Signal;
   
   public class ProfileData
   {
      
      public var profileVersion:String = "1.3";
      
      public var password:String;
      
      public var events:Dictionary = new Dictionary();
      
      public var items:Dictionary = new Dictionary();
      
      public var islandCompletes:Dictionary = new Dictionary();
      
      public var photos:Dictionary = new Dictionary();
      
      public var campaigns:Array = [];
      
      public var dlc:Dictionary;
      
      public var specialAbilities:Array = [];
      
      public var closetLooks:Vector.<PlayerLook> = new Vector.<PlayerLook>();
      
      public var bundlesOwned:Array = [];
      
      public var lastScene:Dictionary = new Dictionary();
      
      public var scores:Dictionary = new Dictionary();
      
      public var musicVolume:Number = 0.5;
      
      public var ambientVolume:Number = 0.5;
      
      public var effectsVolume:Number = 0.5;
      
      public var dialogSpeed:Number = 2;
      
      public var qualityOverride:Number = -1;
      
      public var preferredLanguage:int = 0;
      
      public var age:Number = 6;
      
      public var gender:String;
      
      public var look:PlayerLook;
      
      public var island:String;
      
      public var previousIsland:String;
      
      public var scene:String;
      
      public var lastX:Number;
      
      public var lastY:Number;
      
      public var lastDirection:String;
      
      public var tribeData:TribeData;
      
      public var profileComplete:Boolean;
      
      public var memberStatus:MembershipStatus;
      
      public var avatarFirstName:String = "hamburger";
      
      public var avatarLastName:String = "hamburger";
      
      public var isGuest:Boolean;
      
      public var login:String;
      
      public var pass_hash:String;
      
      public var dbid:Number;
      
      public var guid:String;
      
      private var _credits:Number = 0;
      
      private var _creditsChanged:Signal = new Signal(ProfileData,Number);
      
      public var inventoryType:String;
      
      public var inventorySubType:String;
      
      public var newInventoryCard:Boolean;
      
      public var _userFields:Dictionary;
      
      public function ProfileData(param1:String = null)
      {
         super();
         this.login = param1;
         this.guid = GUID.create();
      }
      
      public function get creditsChanged() : Signal
      {
         return _creditsChanged;
      }
      
      public function get credits() : Number
      {
         return _credits;
      }
      
      public function set credits(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         if(_credits != param1 && !isNaN(param1))
         {
            _loc2_ = _credits;
            _credits = param1;
            _creditsChanged.dispatch(this,_loc2_);
         }
      }
      
      public function get isMember() : Boolean
      {
         var _loc1_:Boolean = false;
         if(memberStatus)
         {
            _loc1_ = memberStatus.statusCode == 4 || memberStatus.statusCode == 5;
         }
         return _loc1_;
      }
      
      public function get schoolGrade() : Number
      {
         return age - 5;
      }
      
      public function get avatarName() : String
      {
         return avatarFirstName + " " + avatarLastName;
      }
      
      public function get userFields() : Dictionary
      {
         return _userFields;
      }
      
      public function assertUserFields() : void
      {
         if(_userFields == null)
         {
            _userFields = new Dictionary();
         }
      }
      
      public function getUserField(param1:String, param2:String = "") : *
      {
         var _loc3_:* = undefined;
         if(_userFields != null)
         {
            if(DataUtils.validString(param2))
            {
               if(param2 in _userFields)
               {
                  if(param1 in _userFields[param2])
                  {
                     _loc3_ = _userFields[param2][param1];
                  }
               }
            }
            else if(param1 in _userFields)
            {
               _loc3_ = _userFields[param1];
            }
         }
         return _loc3_;
      }
      
      public function setUserField(param1:String, param2:*, param3:String = "") : void
      {
         if(_userFields == null)
         {
            _userFields = new Dictionary();
         }
         if(DataUtils.validString(param3))
         {
            if(!(param3 in _userFields))
            {
               _userFields[param3] = new Dictionary();
            }
            _userFields[param3][param1] = param2;
         }
         else
         {
            userFields[param1] = param2;
         }
      }
      
      public function resetUserFieldsForIsland(param1:String) : void
      {
         if(_userFields)
         {
            if(_userFields[param1])
            {
               _userFields[param1] = new Dictionary();
            }
         }
      }
      
      public function toString() : String
      {
         var _loc1_:String = "[ProfileData v" + profileVersion + "\n";
         _loc1_ += "\tevents\n";
         _loc1_ += eventsToString();
         _loc1_ += "\titems\n";
         _loc1_ += itemsToString();
         _loc1_ += "\tphotos\n";
         for(var _loc2_:String in photos)
         {
            _loc1_ += "\t\t" + _loc2_ + "\t" + photos[_loc2_] + "\n";
         }
         _loc1_ += "\tscores\n";
         for(_loc2_ in scores)
         {
            _loc1_ += "\t\t" + _loc2_ + "\t" + scores[_loc2_].score + "\n";
         }
         _loc1_ += "\tlasts\n";
         _loc1_ += lastScenesToString();
         _loc1_ += "\tuser fields\n";
         _loc1_ += userFieldsToString();
         _loc1_ += "\tcompletions\n";
         _loc1_ += completionsToString();
         _loc1_ += JSON.stringify(this,null,"\t");
         return _loc1_ + "]\n";
      }
      
      public function eventsToString() : String
      {
         var _loc1_:String = "";
         for(var _loc2_:String in events)
         {
            _loc1_ += "\t\t" + _loc2_ + "\t" + events[_loc2_] + "\n";
         }
         return _loc1_;
      }
      
      public function itemsToString() : String
      {
         var _loc1_:String = "";
         for(var _loc2_:String in items)
         {
            _loc1_ += "\t\t" + _loc2_ + "\t" + items[_loc2_] + "\n";
         }
         return _loc1_;
      }
      
      public function lastScenesToString() : String
      {
         var _loc1_:String = "";
         for(var _loc2_:String in lastScene)
         {
            _loc1_ += "\t\t" + _loc2_ + "\t" + lastScene[_loc2_] + "\n";
         }
         return _loc1_;
      }
      
      public function userFieldsToString() : String
      {
         var _loc4_:* = undefined;
         var _loc1_:String = null;
         var _loc3_:String = "";
         for(var _loc5_:String in userFields)
         {
            _loc4_ = userFields[_loc5_];
            if(!DataUtils.isSimple(_loc4_))
            {
               _loc5_ += "\n";
               _loc1_ = "";
               for(var _loc2_:String in _loc4_)
               {
                  _loc1_ += "\t\t\t" + _loc2_ + "\t" + _loc4_[_loc2_] + "\n";
               }
               _loc4_ = _loc1_.slice(0,-1);
            }
            _loc3_ += "\t\t" + _loc5_ + "\t" + _loc4_ + "\n";
         }
         return _loc3_;
      }
      
      public function completionsToString() : String
      {
         var _loc1_:String = "";
         for(var _loc2_:String in islandCompletes)
         {
            _loc1_ += "\t\t" + _loc2_ + "\t" + islandCompletes[_loc2_] + "\n";
         }
         return _loc1_;
      }
   }
}

