package game.scenes.lands.shared.world
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.LandEncoder;
   import game.util.Base64;
   
   public class LandSceneData
   {
      
      private static const COMPRESSION:String = "zlib";
      
      protected var _xml:XML;
      
      public function LandSceneData(sceneXML:XML = null)
      {
         super();
         if(sceneXML)
         {
            this._xml = sceneXML;
         }
      }
      
      public function cacheSceneXML(data:LandGameData) : void
      {
         var mapXML:XML = null;
         var tileMaps:Dictionary = data.tileMaps;
         if(this._xml == null)
         {
            this._xml = <scene/>;
         }
         else
         {
            delete this._xml.map;
         }
         var bytes:ByteArray = new ByteArray();
         var encoder:LandEncoder = new LandEncoder();
         for each(var tmap:TileMap in tileMaps)
         {
            mapXML = <map name={tmap.name} rows={tmap.rows} cols={tmap.cols} />;
            this._xml.appendChild(mapXML);
            bytes.length = 0;
            if(tmap.tileSet.setType == "decal")
            {
               encoder.encodeDecalMap(tmap,bytes);
            }
            else
            {
               encoder.encodeTileMap(tmap,bytes);
            }
            bytes.compress("zlib");
            mapXML.appendChild(Base64.encodeByteArray(bytes));
         }
      }
      
      public function fillSceneMaps(tileMaps:Dictionary) : void
      {
         var mapData:ByteArray = null;
         var searchList:* = null;
         var mapXML:XML = null;
         var compression:String = null;
         var encoder:LandEncoder = new LandEncoder();
         for each(var tileMap:TileMap in tileMaps)
         {
            searchList = this._xml.map.(@name == tileMap.name);
            if(searchList.length() == 0)
            {
               tileMap.clearAllTiles();
            }
            else
            {
               mapXML = searchList[0];
               tileMap.resize(mapXML.@rows,mapXML.@cols);
               mapData = Base64.decodeToByteArray(mapXML.text());
               compression = mapXML.@compression;
               if(compression == null || compression == "")
               {
                  mapData.uncompress("zlib");
               }
               else if(compression != "none")
               {
                  mapData.uncompress(compression);
               }
               if(tileMap.tileSet.setType == "decal")
               {
                  encoder.decodeDecalMap(tileMap,mapData);
               }
               else
               {
                  encoder.decodeTileMap(tileMap,mapData);
               }
            }
         }
      }
      
      public function getItemData() : XML
      {
         if(this._xml.hasOwnProperty("items"))
         {
            return this._xml.items[0];
         }
         return null;
      }
      
      public function hasTileData() : Boolean
      {
         return this._xml != null && this._xml.child("map").length() > 0;
      }
      
      public function get xmlData() : XML
      {
         return this._xml;
      }
      
      public function set xmlData(xml:XML) : void
      {
         this._xml = xml;
      }
   }
}

