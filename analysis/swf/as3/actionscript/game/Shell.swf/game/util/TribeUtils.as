package game.util
{
   import ash.core.Entity;
   import engine.ShellApi;
   import game.components.entity.character.Profile;
   import game.data.profile.TribeData;
   
   public class TribeUtils
   {
      
      public static const TRIBE_FIELD:String = "Tribe";
      
      public static const SQUID:String = "squid";
      
      public static const WILDFIRE:String = "wildfire";
      
      public static const YELLOW:String = "yellow";
      
      public static const PATH:String = "path";
      
      public static const FLAGS:String = "flags";
      
      public static const NIGHT:String = "night";
      
      public static const SERAPHIM:String = "seraphim";
      
      public static const NANOBOTS:String = "nanobots";
      
      private static const TRIBES:Vector.<TribeData> = new <TribeData>[new TribeData(0,"squid","Flying Squid"),new TribeData(1,"wildfire","Wildfire"),new TribeData(2,"yellow","Yellowjackets","yellowj"),new TribeData(3,"path","Pathfinders"),new TribeData(4,"flags","Black Flags"),new TribeData(5,"night","Nightcrawlers"),new TribeData(6,"seraphim","Seraphim","seraphins"),new TribeData(7,"nanobots","Nanobots")];
      
      public function TribeUtils()
      {
         super();
      }
      
      public static function getTribeDataByIndex(param1:int) : TribeData
      {
         if(param1 >= 4000)
         {
            param1 -= 4001;
         }
         if(param1 > -1 && param1 < TRIBES.length)
         {
            return TRIBES[param1];
         }
         return null;
      }
      
      public static function getTribeDataById(param1:String) : TribeData
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < TRIBES.length)
         {
            if(TRIBES[_loc2_].id == param1)
            {
               return TRIBES[_loc2_];
            }
            _loc2_++;
         }
         trace("TribeUtils :: getTribeDataById : invalid tribe id : " + param1);
         return null;
      }
      
      public static function getTribeOfPlayer(param1:ShellApi) : TribeData
      {
         var _loc2_:* = undefined;
         if(param1.profileManager.active.tribeData == null)
         {
            _loc2_ = param1.getUserField("Tribe");
            trace("TRIBE VALUE RETURNED FROM USERFIELD: " + _loc2_);
            if(DataUtils.isValidStringOrNumber(_loc2_))
            {
               param1.profileManager.active.tribeData = TribeUtils.getTribeDataByIndex(_loc2_ as int);
            }
         }
         return param1.profileManager.active.tribeData;
      }
      
      public static function getTribeByEntity(param1:Entity) : TribeData
      {
         var _loc2_:Profile = param1.get(Profile);
         if(_loc2_)
         {
            return _loc2_.profileData.tribeData;
         }
         return null;
      }
      
      public static function setPlayerTribe(param1:String, param2:ShellApi, param3:Boolean = false, param4:Function = null) : void
      {
         var _loc5_:TribeData = TribeUtils.getTribeDataById(param1);
         if(_loc5_)
         {
            trace("TribeUtils :: setPlayerTribe : setting to tribeData: " + _loc5_.name);
            param2.profileManager.active.tribeData = _loc5_;
            param2.setUserField("Tribe",convertId(_loc5_.index,false),"",param3,param4);
         }
         else
         {
            trace("TribeUtils :: setPlayerTribe : no TribeData found for tribeId: " + param1);
            if(param4 != null)
            {
               param4();
            }
         }
      }
      
      public static function convertId(param1:int, param2:Boolean = true) : int
      {
         if(param2)
         {
            return param1 - 4001;
         }
         return param1 + 4001;
      }
      
      public static function get tribeTotal() : int
      {
         return TRIBES.length;
      }
   }
}

