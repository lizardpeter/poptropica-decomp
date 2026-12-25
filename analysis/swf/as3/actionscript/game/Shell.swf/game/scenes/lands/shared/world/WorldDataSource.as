package game.scenes.lands.shared.world
{
   import engine.ShellApi;
   import engine.util.Command;
   import flash.utils.ByteArray;
   import game.scenes.lands.shared.tileLib.classes.LandEncoder;
   
   public class WorldDataSource
   {
      
      protected var galaxy:LandGalaxy;
      
      public function WorldDataSource(galaxy:LandGalaxy)
      {
         super();
         this.galaxy = galaxy;
      }
      
      public function saveSceneLocation(realm:LandRealmData) : void
      {
      }
      
      public function getWorldXml(galaxy:LandGalaxy, curTime:Number) : XML
      {
         return new LandEncoder().encodeWorld(galaxy,curTime);
      }
      
      public function restoreFromXml(worldXML:XML, galaxy:LandGalaxy) : void
      {
         new LandEncoder().decodeFileWorld(galaxy,worldXML);
      }
      
      public function visitRealm(realm:LandRealmData) : void
      {
      }
      
      public function visitScene(realm:LandRealmData) : void
      {
      }
      
      public function createNewRealm(galaxy:LandGalaxy, biome:String, seed:uint, size:int, name:String, callback:Function) : void
      {
      }
      
      public function destroyRealm(realm:LandRealmData, callback:Function) : void
      {
         galaxy.removeRealm(realm);
         if(Boolean(callback))
         {
            callback(null);
         }
      }
      
      public function saveCurScene(onSaved:Function = null) : void
      {
         if(onSaved != null)
         {
            onSaved(true,0);
         }
      }
      
      public function saveSceneAndThumbnail(thumbData:ByteArray, onSaved:Function) : void
      {
         if(onSaved != null)
         {
            onSaved(true,0);
         }
      }
      
      public function saveGalaxy() : void
      {
      }
      
      public function saveCurRealm() : void
      {
      }
      
      public function tryLoadScene(realm:LandRealmData, sceneX:int, sceneY:int, callback:Function = null) : Boolean
      {
         return false;
      }
      
      public function loadGalaxy(onLoaded:Function = null) : void
      {
      }
      
      public function loadServerGalaxy(shell:ShellApi, worldPath:String, onLoaded:Function = null) : void
      {
         galaxy.loadSource = "server";
         shell.loadFile(worldPath,Command.create(this.serverWorldLoaded,onLoaded));
      }
      
      protected function serverWorldLoaded(xml:XML, onLoaded:Function) : void
      {
         var error:String = null;
         if(xml == null)
         {
            error = "no data";
         }
         else
         {
            new LandEncoder().decodeFileWorld(galaxy,xml);
         }
         if(Boolean(onLoaded))
         {
            onLoaded(error);
         }
      }
      
      protected function getObjectString(obj:Object) : String
      {
         var sub:Object = null;
         var result:String = "{\n";
         for(var s:String in obj)
         {
            sub = obj[s];
            if(sub is Number)
            {
               result += s + ": " + sub;
            }
            else if(sub is String)
            {
               result += s + ": " + sub;
            }
            else if(sub is Array)
            {
               result += s + ": " + this.getArrayString(sub as Array);
            }
            else if(sub is Object)
            {
               result += s + ": " + this.getObjectString(sub);
            }
            else
            {
               result += s + ": " + sub;
            }
            result += "\n";
         }
         return result + "}";
      }
      
      protected function getArrayString(a:Array) : String
      {
         var sub:Object = null;
         var i:int = 0;
         var result:String = "[\n";
         for(i = a.length - 1; i >= 0; )
         {
            sub = a[i];
            if(sub is Number)
            {
               result += sub;
            }
            else if(sub is String)
            {
               result += sub;
            }
            else if(sub is Array)
            {
               result += "\n" + this.getArrayString(sub as Array);
            }
            else if(sub is Object)
            {
               result += "\n" + this.getObjectString(sub);
            }
            else
            {
               result += sub;
            }
            if(i > 0)
            {
               result += ", ";
            }
            i--;
         }
         return result + "]";
      }
      
      protected function createGalaxyFromObject(galaxyObj:Object) : void
      {
         var realmObj:Object = null;
         var realm:LandRealmData = null;
         var lastVisited:LandRealmData = null;
         var lastVisitTime:Number = 0;
         var count:int = 0;
         for(var realmId:int in galaxyObj)
         {
            realmObj = galaxyObj[realmId];
            if(realmObj != null)
            {
               realm = this.makeRealm(realmObj,realmId);
               if(lastVisited == null || realm.last_visit_time > lastVisitTime)
               {
                  lastVisited = realm;
                  lastVisitTime = realm.last_visit_time;
               }
            }
         }
         if(lastVisited != null)
         {
            galaxy.setCurRealm(lastVisited);
         }
         else if(galaxy.getRealmCount() > 0)
         {
            galaxy.setCurRealm(galaxy.getRealms()[0]);
         }
      }
      
      protected function makeRealm(realmObj:Object, realmId:int) : LandRealmData
      {
         var realm:LandRealmData = null;
         realm = galaxy.createNewRealm(realmObj.realm_seed,realmObj.biome_name,realmObj.size,realmObj.realm_name);
         realm.id = realmId;
         realm.thumbURL = realmObj.thumbnail_file_path;
         if(realmObj.scenes_array != null)
         {
            realm.copySceneMap(realmObj.scenes_array);
         }
         if(realmObj.realm_shared != null)
         {
            realm.shareStatus = realmObj.realm_shared;
         }
         if(realmObj.realm_approved != null)
         {
            realm.approveStatus = realmObj.realm_approved;
         }
         realm.rating = realmObj.realm_rating;
         if(realmObj.realm_created_by_login != null)
         {
            realm.creator_login = realmObj.realm_created_by_login;
         }
         if(!isNaN(realmObj.realm_shared_date))
         {
            realm.sharedDate = realmObj.realm_shared_date;
         }
         if(realmObj.scenes_array != null)
         {
            realm.copySceneMap(realmObj.scenes_array);
         }
         if(realmObj.realm_last_visited != null)
         {
            realm.last_visit_time = realmObj.realm_last_visited;
         }
         if(realmObj.scene_id != null)
         {
            realm.curLoc.setTo(realmObj.scene_id,0);
            if(realmObj.file_data)
            {
               realm.setLocationData(realmObj.scene_id,0,new XML(realmObj.file_data));
            }
         }
         realm.playerPosition.setTo(realmObj.x_position,realmObj.y_position);
         return realm;
      }
   }
}

