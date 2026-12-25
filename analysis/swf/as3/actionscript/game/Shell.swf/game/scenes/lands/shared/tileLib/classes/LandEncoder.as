package game.scenes.lands.shared.tileLib.classes
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.templates.TileTemplate;
   import game.scenes.lands.shared.world.LandGalaxy;
   import game.scenes.lands.shared.world.LandRealmData;
   import game.scenes.lands.shared.world.LandSceneData;
   import game.util.Base64;
   
   public class LandEncoder
   {
      
      private const COMPRESSION:String = "none";
      
      private const CURRENT_VERESION:String = "1.10";
      
      private const MAP_COMPRESSION:String = "zlib";
      
      private const MAP_ENCODING:String = "base64";
      
      private var version:String;
      
      public function LandEncoder()
      {
         super();
      }
      
      private function encodeHeader(xml:XML) : void
      {
         xml.@version = "1.10";
         xml.@compression = "none";
      }
      
      private function decodeHeader(xml:XML) : void
      {
         this.version = xml.attribute("version");
      }
      
      public function encodeWorld(galaxy:LandGalaxy, time:Number = 0) : XML
      {
         var scene:* = null;
         var i:int = 0;
         var landXML:XML = <land />;
         this.encodeHeader(landXML);
         var dayPct:Number = time;
         var worldXML:XML = <world time={dayPct.toFixed(2)} />;
         landXML.appendChild(worldXML);
         var curRealm:LandRealmData = galaxy.curRealm;
         if(curRealm)
         {
            if(curRealm.id != 0)
            {
               worldXML.@curRealm = curRealm.id;
            }
            else
            {
               worldXML.@curRealm = curRealm.name;
            }
         }
         var worldData:Vector.<LandRealmData> = galaxy.getRealms();
         for(i = worldData.length - 1; i >= 0; )
         {
            this.encodeRealm(worldData[i],worldXML);
            i--;
         }
         return landXML;
      }
      
      public function decodeFileWorld(galaxy:LandGalaxy, xml:XML) : void
      {
         var i:int = 0;
         this.decodeHeader(xml);
         if(this.version == "1.00")
         {
            this.decodeLegacyXML(galaxy,xml);
            return;
         }
         var curRealm:String = xml.world.@curRealm;
         var realmId:int = parseInt(curRealm);
         var realms:Vector.<LandRealmData> = galaxy.getRealms();
         realms.length = 0;
         var childList:XMLList = xml.world.child("realm");
         var len:int = childList.length();
         for(i = 0; i < len; )
         {
            realms.push(this.decodeRealm(childList[i]));
            i++;
         }
         if(isNaN(realmId))
         {
            galaxy.setRealmByName(curRealm);
         }
         else
         {
            galaxy.setRealmById(realmId);
         }
      }
      
      public function decodeLegacyXML(galaxy:LandGalaxy, xml:XML) : void
      {
         var i:int = 0;
         var curPlanet:String = xml.world.@curBiome;
         var biomes:Vector.<LandRealmData> = galaxy.getRealms();
         biomes.length = 0;
         var childList:XMLList = xml.world.child("biome");
         var len:int = childList.length();
         for(i = 0; i < len; )
         {
            biomes.push(this.decodeRealm(childList[i]),10);
            i++;
         }
         galaxy.setRealmByName(curPlanet);
      }
      
      public function encodeTemplate(template:TileTemplate) : XML
      {
         var gridXML:XML = null;
         var grids:Dictionary = template.getGrids();
         var compression:String = "zlib";
         var xml:XML = <template width={template.width} height={template.height} />;
         var bytes:ByteArray = new ByteArray();
         for each(var tmap:TileMap in grids)
         {
            gridXML = <map name={tmap.name} rows={tmap.rows} cols={tmap.cols} />;
            xml.appendChild(gridXML);
            bytes.length = 0;
            if(tmap.name.indexOf("decal") != -1)
            {
               this.encodeDecalMap(tmap,bytes);
            }
            else
            {
               this.encodeTileMap(tmap,bytes);
            }
            bytes.compress(compression);
            gridXML.appendChild(Base64.encodeByteArray(bytes));
         }
         return xml;
      }
      
      public function decodeTemplate(template:TileTemplate, xml:XML) : Boolean
      {
         var width:int = 0;
         var height:int = 0;
         var tileMap:TileMap = null;
         var mapData:ByteArray = null;
         var compression:String = null;
         var mapXML:XML = null;
         var i:int = 0;
         var grids:Dictionary = new Dictionary();
         if(xml.hasOwnProperty("@compression"))
         {
            compression = xml.attribute("compression");
         }
         else
         {
            compression = "zlib";
         }
         if(!xml.hasOwnProperty("@width") || !xml.hasOwnProperty("@height"))
         {
            return false;
         }
         height = int(xml.attribute("height"));
         width = int(xml.attribute("width"));
         if(isNaN(height) || height <= 0 || isNaN(width) || width <= 0)
         {
            return false;
         }
         if(xml.hasOwnProperty("@rowOffset"))
         {
            template.rowOffset = xml.@rowOffset;
         }
         var templateMaps:XMLList = xml.children();
         var len:int = templateMaps.length();
         for(i = 0; i < len; )
         {
            mapXML = templateMaps[i];
            tileMap = new TileMap(mapXML.@name.toString());
            grids[tileMap.name] = tileMap;
            tileMap.init(mapXML.@rows,mapXML.@cols);
            mapData = Base64.decodeToByteArray(mapXML.text());
            mapData.uncompress(compression);
            if(tileMap.name.indexOf("decal") != -1)
            {
               this.decodeDecalMap(tileMap,mapData);
            }
            else
            {
               this.decodeTileMap(tileMap,mapData);
            }
            i++;
         }
         template.setTemplateData(grids,width,height);
         return true;
      }
      
      public function encodeTileMap(tileMap:TileMap, data:ByteArray) : void
      {
         var r:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = tileMap.getTiles();
         var rows:int = tileMap.rows;
         var cols:int = tileMap.cols;
         for(r = rows - 1; r >= 0; )
         {
            for(c = cols - 1; c >= 0; )
            {
               data.writeUnsignedInt(tiles[r][c].type);
               c--;
            }
            r--;
         }
      }
      
      public function encodeDecalMap(tileMap:TileMap, data:ByteArray) : void
      {
         var tile:LandTile = null;
         var decalCode:uint = 0;
         var r:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = tileMap.getTiles();
         var cols:int = tileMap.cols;
         for(r = tileMap.rows - 1; r >= 0; )
         {
            for(c = cols - 1; c >= 0; )
            {
               tile = tiles[r][c];
               if(tile.type == 0)
               {
                  data.writeUnsignedInt(0);
               }
               else
               {
                  decalCode = uint(tile.type | tile.tileDataY << 24 | 0xFF0000 & tile.tileDataX << 16);
                  data.writeUnsignedInt(decalCode);
               }
               c--;
            }
            r--;
         }
      }
      
      public function decodeDecalMap(tileMap:TileMap, data:ByteArray) : void
      {
         var decalCode:uint = 0;
         var tile:LandTile = null;
         var r:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = tileMap.getTiles();
         for(r = tileMap.rows - 1; r >= 0; )
         {
            for(c = tileMap.cols - 1; c >= 0; )
            {
               tile = tiles[r][c];
               decalCode = data.readUnsignedInt();
               if(decalCode == 0)
               {
                  tile.type = 0;
               }
               else
               {
                  tile.type = 0xFFFF & decalCode;
                  tile.tileDataY = decalCode >> 24;
                  tile.tileDataX = 0xFF & decalCode >> 16;
                  if(tile.tileDataX >= 128)
                  {
                     tile.tileDataX -= 256;
                  }
               }
               c--;
            }
            r--;
         }
      }
      
      public function decodeTileMap(tileMap:TileMap, data:ByteArray) : void
      {
         var r:int = 0;
         var c:int = 0;
         var tiles:Vector.<Vector.<LandTile>> = tileMap.getTiles();
         for(r = tileMap.rows - 1; r >= 0; )
         {
            for(c = tileMap.cols - 1; c >= 0; )
            {
               tiles[r][c].type = data.readUnsignedInt();
               c--;
            }
            r--;
         }
      }
      
      public function decodeTiles(tiles:Vector.<Vector.<LandTile>>, data:ByteArray) : void
      {
         var tileRow:Vector.<LandTile> = undefined;
         var r:int = 0;
         var c:int = 0;
         for(r = tiles.length - 1; r >= 0; )
         {
            tileRow = tiles[r];
            for(c = tileRow.length - 1; c >= 0; )
            {
               tileRow[c].type = data.readUnsignedInt();
               c--;
            }
            r--;
         }
      }
      
      public function encodeTiles(tiles:Vector.<Vector.<LandTile>>, data:ByteArray) : void
      {
         var tileRow:Vector.<LandTile> = undefined;
         var r:int = 0;
         var c:int = 0;
         var rows:int = int(tiles.length);
         if(rows == 0)
         {
            return;
         }
         var cols:int = int(tiles[0].length);
         for(r = rows - 1; r >= 0; )
         {
            tileRow = tiles[r];
            for(c = cols - 1; c >= 0; )
            {
               data.writeUnsignedInt(tileRow[c].type);
               c--;
            }
            r--;
         }
      }
      
      public function encodeRealm(realm:LandRealmData, worldXML:XML) : void
      {
         var sceneData:LandSceneData = null;
         var scene:XML = null;
         var realmNode:XML = <realm name={realm.name} id={realm.id} seed={"0x" + realm.seed.toString(16)} size={realm.realmSize}
							curScene={"0x" + realm.curLoc.x.toString(16)} playerLoc={realm.playerPosition.toString()}
							biome={realm.biome} scenes={realm.sceneMap.join()} />;
         if(realm.thumbURL != null && realm.thumbURL != "")
         {
            realmNode.@thumb = realm.thumbURL;
         }
         if(realm.last_visit_time > 0)
         {
            realmNode.@last_visit = realm.last_visit_time;
         }
         if(realm.creator_login != null)
         {
            realmNode.@creator = realm.creator_login;
         }
         if(realm.avatar_name != null)
         {
            realmNode.@avatar = realm.avatar_name;
         }
         if(realm.shareStatus != 0)
         {
            realmNode.@shareStatus = realm.shareStatus;
         }
         if(realm.approveStatus != 0)
         {
            realmNode.@approveStatus = realm.approveStatus;
         }
         if(realm.sharedDate != 0)
         {
            realmNode.@sharedDate = realm.sharedDate;
         }
         if(realm.rating != 0)
         {
            realmNode.@rating = realm.rating;
         }
         worldXML.appendChild(realmNode);
         var myScenes:Dictionary = realm.getScenes();
         for(var n:int in myScenes)
         {
            sceneData = myScenes[n];
            scene = sceneData.xmlData;
            if(scene != null)
            {
               scene.@x = n;
               realmNode.appendChild(scene);
            }
         }
      }
      
      public function decodeRealm(realmNode:XML, posRadix:int = 16) : LandRealmData
      {
         var realm:LandRealmData = null;
         var str:String = null;
         var sceneXML:XML = null;
         var y:int = 0;
         var x:int = 0;
         var i:int = 0;
         if(realmNode.hasOwnProperty("@size"))
         {
            realm = new LandRealmData(realmNode.@biome,realmNode.@seed,realmNode.@size,realmNode.@name);
         }
         else
         {
            realm = new LandRealmData(realmNode.@name,realmNode.@seed);
         }
         if(realmNode.hasOwnProperty("@id"))
         {
            realm.id = realmNode.@id;
         }
         if(realmNode.hasOwnProperty("@thumb"))
         {
            realm.thumbURL = realmNode.@thumb;
         }
         if(realmNode.hasOwnProperty("@last_visit"))
         {
            realm.last_visit_time = realmNode.@last_visit;
         }
         if(realmNode.hasOwnProperty("@scenes"))
         {
            str = realmNode.@scenes;
            realm.copySceneMap(str.split(","));
         }
         if(realmNode.hasOwnProperty("@shareStatus"))
         {
            realm.shareStatus = realmNode.@shareStatus;
         }
         if(realmNode.hasOwnProperty("@approveStatus"))
         {
            realm.approveStatus = realmNode.@approveStatus;
         }
         if(realmNode.hasOwnProperty("@rating"))
         {
            realm.rating = realmNode.@rating;
         }
         if(realmNode.hasOwnProperty("@sharedDate"))
         {
            realm.sharedDate = realmNode.@sharedDate;
         }
         if(realmNode.hasOwnProperty("@creator"))
         {
            realm.creator_login = realmNode.@creator;
         }
         if(realmNode.hasOwnProperty("@avatar"))
         {
            realm.avatar_name = realmNode.@avatar;
         }
         realm.curLoc.x = realmNode.@curScene;
         realm.playerPosition.fromString(realmNode.@playerLoc,posRadix);
         var sceneList:XMLList = realmNode.child("scene");
         var len:int = sceneList.length();
         for(i = 0; i < len; )
         {
            sceneXML = sceneList[i];
            x = int(sceneXML.@x);
            if(sceneXML.hasOwnProperty("@y"))
            {
               y = int(sceneXML.@y);
            }
            realm.setSceneData(x,y,new LandSceneData(sceneXML));
            i++;
         }
         return realm;
      }
   }
}

