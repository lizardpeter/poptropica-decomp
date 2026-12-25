package game.scenes.lands.shared.world
{
   import game.scenes.lands.shared.classes.Location;
   
   public class LandGalaxy
   {
      
      public var loadSource:String;
      
      private var _isPublic:Boolean = false;
      
      protected var realmList:Vector.<LandRealmData>;
      
      protected var _curRealm:LandRealmData;
      
      protected var _saveLoc:Location;
      
      public function LandGalaxy()
      {
         super();
         this.realmList = new Vector.<LandRealmData>();
         this._saveLoc = new Location();
      }
      
      public function get isPublicGalaxy() : Boolean
      {
         return this._isPublic;
      }
      
      public function set isPublicGalaxy(b:Boolean) : void
      {
         this._isPublic = b;
      }
      
      public function get curRealm() : LandRealmData
      {
         return this._curRealm;
      }
      
      public function get curRealmSize() : int
      {
         return this._curRealm.realmSize;
      }
      
      public function get maxSceneX() : int
      {
         return this._curRealm.realmSize - 1;
      }
      
      public function get curRealmSeed() : uint
      {
         return this._curRealm.seed;
      }
      
      public function get curSceneData() : LandSceneData
      {
         return this._curRealm.curSceneData;
      }
      
      public function get curLoc() : Location
      {
         return this._curRealm.curLoc;
      }
      
      public function get landingScene() : int
      {
         return this.curRealm.realmSize / 2;
      }
      
      public function get saveLoc() : Location
      {
         return this._saveLoc;
      }
      
      public function getRealms() : Vector.<LandRealmData>
      {
         return this.realmList;
      }
      
      public function getRealmCount() : int
      {
         return this.realmList.length;
      }
      
      public function setCurRealm(realm:LandRealmData) : void
      {
         this._curRealm = realm;
         this._curRealm.goCurrentLoc();
         this.saveLoc.x = this._curRealm.curLoc.x;
         this.saveLoc.y = this._curRealm.curLoc.y;
      }
      
      public function setRealmByIndex(realmIndex:int) : void
      {
         if(realmList.length == 0)
         {
            this._curRealm = null;
            return;
         }
         if(realmIndex > this.realmList.length || realmIndex < 0)
         {
            realmIndex = 0;
         }
         this.setCurRealm(this.realmList[realmIndex]);
      }
      
      public function setRealmByName(name:String) : LandRealmData
      {
         this._curRealm = this.getRealmByName(name);
         if(this._curRealm == null)
         {
            this._curRealm = this.createNewRealm(Math.random() * 4294967295,name);
         }
         this._curRealm.goCurrentLoc();
         this.saveLoc.x = this._curRealm.curLoc.x;
         this.saveLoc.y = this._curRealm.curLoc.y;
         return this._curRealm;
      }
      
      public function setRealmById(id:uint) : LandRealmData
      {
         this._curRealm = this.getRealmById(id);
         if(this._curRealm == null)
         {
            return null;
         }
         this._curRealm.goCurrentLoc();
         this.saveLoc.x = this._curRealm.curLoc.x;
         this.saveLoc.y = this._curRealm.curLoc.y;
         return this._curRealm;
      }
      
      public function getRealmByName(realmName:String) : LandRealmData
      {
         var i:int = 0;
         for(i = this.realmList.length - 1; i >= 0; )
         {
            if(this.realmList[i].name == realmName)
            {
               return this.realmList[i];
            }
            i--;
         }
         return null;
      }
      
      public function getRealmById(id:uint) : LandRealmData
      {
         var i:int = 0;
         for(i = this.realmList.length - 1; i >= 0; )
         {
            if(this.realmList[i].id == id)
            {
               return this.realmList[i];
            }
            i--;
         }
         return null;
      }
      
      public function addRealm(realm:LandRealmData) : void
      {
         this.realmList.push(realm);
      }
      
      public function removeRealm(realm:LandRealmData) : void
      {
         var i:int = 0;
         for(i = this.realmList.length - 1; i >= 0; )
         {
            if(this.realmList[i] == realm)
            {
               this.realmList[i] = this.realmList[this.realmList.length - 1];
               this.realmList.pop();
            }
            i--;
         }
      }
      
      public function removeRealmById(realmId:uint) : void
      {
         var i:int = 0;
         for(i = this.realmList.length - 1; i >= 0; )
         {
            if(this.realmList[i].id == realmId)
            {
               this.realmList[i] = this.realmList[this.realmList.length - 1];
               this.realmList.pop();
            }
            i--;
         }
      }
      
      public function createNewRealm(seed:uint = 0, biomeType:String = "grass", size:int = 256, realmName:String = null) : LandRealmData
      {
         if(seed == 0)
         {
            seed = Math.random() * 4294967295;
         }
         var realm:LandRealmData = new LandRealmData(biomeType,seed,size,realmName);
         this.realmList.push(realm);
         return realm;
      }
      
      public function clearAllRealms() : void
      {
         this.realmList.length = 0;
         this._curRealm = null;
         this._saveLoc.setTo(0,0);
      }
      
      public function getUniqueId() : uint
      {
         var i:int = 0;
         var id:uint = 1;
         for(i = this.realmList.length - 1; i >= 0; )
         {
            if(this.realmList[i].id == id)
            {
               id++;
            }
            i--;
         }
         return id;
      }
      
      public function resetRealms() : void
      {
         var i:int = 0;
         for(i = this.realmList.length - 1; i >= 0; )
         {
            this.realmList[i].reset();
            i--;
         }
         this._curRealm.seed = Math.random() * 4294967295;
         this._saveLoc.setTo(0,0);
      }
      
      public function isLandingScene() : Boolean
      {
         if(this.curLoc == null)
         {
            return false;
         }
         return this.curLoc.x == this.landingScene;
      }
   }
}

