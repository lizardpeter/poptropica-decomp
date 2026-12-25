package game.scenes.lands.shared.world
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.Location;
   
   public class LandRealmData
   {
      
      public static const REALM_STATUS_NONE:int = 0;
      
      public static const REALM_STATUS_SHARED:int = 1;
      
      public static const REALM_STATUS_APPROVED:int = 2;
      
      public static const REALM_STATUS_REJECTED:int = 4;
      
      protected var _realmSize:int;
      
      protected var realmName:String;
      
      protected var _biomeType:String;
      
      protected var _id:uint;
      
      protected var realmScenes:Dictionary;
      
      protected var sceneLoc:Location;
      
      protected var _curSceneData:LandSceneData;
      
      protected var _playerPosition:Location;
      
      public var thumbURL:String;
      
      public var shareStatus:int = 0;
      
      public var sharedDate:int = 0;
      
      public var approveStatus:int = 0;
      
      public var sceneMap:Array;
      
      public var rating:int;
      
      private var _realmSeed:uint;
      
      public var last_visit_time:Number = 0;
      
      public var creator_login:String;
      
      public var avatar_name:String;
      
      public function LandRealmData(biomeType:String, realmSeed:uint = 0, size:int = 256, newName:String = "")
      {
         super();
         if(newName == "" || newName == null)
         {
            this.realmName = biomeType;
         }
         else
         {
            this.realmName = newName;
         }
         this._realmSize = size;
         this._biomeType = biomeType;
         this.realmScenes = new Dictionary();
         this._realmSeed = realmSeed;
         this._playerPosition = new Location(1400,100);
         this.sceneLoc = new Location(size / 2);
         this.initSceneMap();
      }
      
      public static function GetRealmIdFromCode(code:String) : uint
      {
         var _loc2_:String = null;
         _loc2_ = "23456789bcdhjmpqrtvwxyz";
         var ind:int = 0;
         var new_id:uint = 0;
         var i:int = 0;
         var base:int = "23456789bcdhjmpqrtvwxyz".length;
         var len:int = code.length;
         while(i < len)
         {
            new_id *= base;
            ind = "23456789bcdhjmpqrtvwxyz".indexOf(code.charAt(i++));
            if(ind == -1)
            {
               return 0;
            }
            new_id += ind;
         }
         return new_id;
      }
      
      public function get realmSize() : int
      {
         return this._realmSize;
      }
      
      public function get name() : String
      {
         return this.realmName;
      }
      
      public function get biome() : String
      {
         return this._biomeType;
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function set id(n:uint) : void
      {
         this._id = n;
      }
      
      public function get curLoc() : Location
      {
         return this.sceneLoc;
      }
      
      public function get curSceneData() : LandSceneData
      {
         return this._curSceneData;
      }
      
      public function get playerPosition() : Location
      {
         return this._playerPosition;
      }
      
      public function get seed() : uint
      {
         return this._realmSeed;
      }
      
      public function set seed(n:uint) : void
      {
         this._realmSeed = n;
      }
      
      public function initSceneMap() : void
      {
         var i:int = 0;
         this.sceneMap = new Array(this.realmSize);
         for(i = this.realmSize - 1; i >= 0; )
         {
            this.sceneMap[i] = 0;
            i--;
         }
      }
      
      public function copySceneMap(newMap:Array) : void
      {
         var i:int = 0;
         var len:int = int(newMap.length);
         this.sceneMap.length = len;
         for(i = 0; i < len; )
         {
            this.sceneMap[i] = Number(newMap[i]);
            i++;
         }
      }
      
      public function hasSceneData(sceneNum:int) : Boolean
      {
         return this.realmScenes[sceneNum] != null;
      }
      
      public function getSceneCount() : int
      {
         var i:int = 0;
         var count:int = 0;
         for(i = this.sceneMap.length - 1; i >= 0; )
         {
            if(this.sceneMap[i] != 0)
            {
               count++;
            }
            i--;
         }
         return count;
      }
      
      public function hasSavedScenes() : Boolean
      {
         var i:int = 0;
         for(i = this.sceneMap.length - 1; i >= 0; )
         {
            if(this.sceneMap[i] != 0)
            {
               return true;
            }
            i--;
         }
         return false;
      }
      
      public function hasSavedData(sceneNum:int) : Boolean
      {
         return this.sceneMap[sceneNum] != 0;
      }
      
      public function getRealmCode() : String
      {
         var _loc1_:String = null;
         _loc1_ = "23456789bcdhjmpqrtvwxyz";
         var base:uint = uint("23456789bcdhjmpqrtvwxyz".length);
         var num:uint = this.id;
         var codeString:String = "";
         while(num > 0)
         {
            codeString = "23456789bcdhjmpqrtvwxyz".charAt(num % base) + codeString;
            num /= base;
         }
         return codeString;
      }
      
      public function reset() : void
      {
         this.realmScenes = new Dictionary();
         this.sceneLoc.setTo(this._realmSize / 2,0);
         this._curSceneData = null;
      }
      
      public function goCurrentLoc() : void
      {
         this._curSceneData = this.getSceneData(this.curLoc.x,this.curLoc.y);
      }
      
      public function createEmptyScene(x:int, y:int) : LandSceneData
      {
         var sceneData:LandSceneData = new LandSceneData();
         this.setSceneData(x,y,sceneData);
         return sceneData;
      }
      
      public function deleteSceneData(x:int, y:int) : void
      {
         delete this.realmScenes[x];
      }
      
      public function setCurLocation(sceneX:int, sceneY:int) : void
      {
         this.curLoc.setTo(sceneX,sceneY);
         this._curSceneData = this.getSceneData(sceneX,sceneY);
      }
      
      public function setLocationData(sceneX:int, sceneY:int, sceneXML:XML) : void
      {
         var sceneData:LandSceneData = this.getSceneData(sceneX,sceneY);
         if(sceneData == null)
         {
            sceneData = new LandSceneData(sceneXML);
            this.setSceneData(sceneX,sceneY,sceneData);
         }
         else
         {
            sceneData.xmlData = sceneXML;
         }
      }
      
      public function cacheCurScene(data:LandGameData) : void
      {
         if(this._curSceneData == null)
         {
            this._curSceneData = new LandSceneData();
            this.setSceneData(this.sceneLoc.x,this.sceneLoc.y,this._curSceneData);
         }
         this.sceneMap[this.sceneLoc.x] = 1;
         this.curSceneData.cacheSceneXML(data);
      }
      
      public function getSceneData(x:int, y:int) : LandSceneData
      {
         return this.realmScenes[x];
      }
      
      public function setSceneData(x:int, y:int, scene:LandSceneData) : void
      {
         this.realmScenes[x] = scene;
      }
      
      public function moveLeft() : void
      {
         this.sceneLoc.x--;
         if(this.sceneLoc.x < 0)
         {
            this.sceneLoc.x = this.realmSize - 1;
         }
         this._curSceneData = this.realmScenes[this.curLoc.x];
      }
      
      public function moveRight() : void
      {
         if(this.sceneLoc.x == this.realmSize - 1)
         {
            this.sceneLoc.x = 0;
         }
         else
         {
            this.sceneLoc.x++;
         }
         this._curSceneData = this.realmScenes[this.curLoc.x];
      }
      
      public function getScenes() : Dictionary
      {
         return this.realmScenes;
      }
   }
}

