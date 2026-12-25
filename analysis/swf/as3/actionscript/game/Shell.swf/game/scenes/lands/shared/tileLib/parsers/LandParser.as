package game.scenes.lands.shared.tileLib.parsers
{
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.renderers.BuildingOutliner;
   import game.scenes.lands.shared.tileLib.renderers.BuildingRenderer;
   import game.scenes.lands.shared.tileLib.renderers.DecalHitRenderer;
   import game.scenes.lands.shared.tileLib.renderers.DecalRenderer;
   import game.scenes.lands.shared.tileLib.renderers.MapRenderer;
   import game.scenes.lands.shared.tileLib.renderers.TerrainOutliner;
   import game.scenes.lands.shared.tileLib.renderers.TerrainRenderer;
   import game.scenes.lands.shared.tileLib.renderers.TreeRenderer;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.world.BiomeWeatherType;
   import game.scenes.lands.shared.world.RealmBiomeData;
   
   public class LandParser
   {
      
      private var tileSets:Dictionary;
      
      private var tileMaps:Dictionary;
      
      private var screenBounds:Rectangle;
      
      private var gameData:LandGameData;
      
      private var generatorParser:GeneratorParser;
      
      public function LandParser(tileBounds:Rectangle, gameData:LandGameData)
      {
         super();
         this.screenBounds = tileBounds;
         this.gameData = gameData;
         this.tileSets = gameData.tileSets;
         this.tileMaps = gameData.tileMaps;
      }
      
      public function parseBiome(xml:XML, biomeName:String) : void
      {
         var tileParser:TileParser = new TileParser(this.gameData);
         tileParser.parseBiomeSets(xml,biomeName);
         this.generatorParser = new GeneratorParser();
         this.parseSky(xml.child("sky")[0]);
         var tileLayers:Dictionary = new Dictionary();
         tileLayers["foreground"] = this.gameData.fgLayer;
         tileLayers["background"] = this.gameData.bgLayer;
         this.parseTileLayers(xml.child("tileLayer"),tileLayers);
         if(xml.hasOwnProperty("@gravity"))
         {
            this.gameData.biomeData.gravity = xml.@gravity;
         }
         else
         {
            this.gameData.biomeData.gravity = NaN;
         }
         this.parseWeather(xml.child("weather")[0]);
      }
      
      public function parseWeather(xml:XML) : void
      {
         var node:XML = null;
         var i:int = 0;
         var childs:XMLList = xml.children();
         var biomeData:RealmBiomeData = this.gameData.biomeData;
         biomeData.weatherTypes.length = childs.length();
         for(i = childs.length() - 1; i >= 0; )
         {
            node = childs[i];
            if(node.hasOwnProperty("@rarity"))
            {
               biomeData.weatherTypes[i] = new BiomeWeatherType(node.name(),node.@rarity);
            }
            else
            {
               biomeData.weatherTypes[i] = new BiomeWeatherType(node.name());
            }
            i--;
         }
      }
      
      public function parseSky(xml:XML) : void
      {
         if(xml == null)
         {
            return;
         }
         var tops:String = xml.top;
         var bots:String = xml.bottom;
         this.gameData.biomeData.bottomSkyColors = bots.split(",");
         this.gameData.biomeData.topSkyColors = tops.split(",");
      }
      
      public function parseTileLayers(xmlList:XMLList, layers:Dictionary) : void
      {
         var layerNode:XML = null;
         var layer:TileLayer = null;
         var name:String = null;
         var maps:XMLList = null;
         var mapCount:int = 0;
         var tileMaps:Vector.<TileMap> = undefined;
         var i:int = 0;
         var j:int = 0;
         var len:int = xmlList.length();
         for(i = 0; i < len; )
         {
            layerNode = xmlList[i];
            name = layerNode.attribute("name");
            layer = layers[name];
            if(layer != null)
            {
               maps = layerNode.child("tileMap");
               mapCount = maps.length();
               tileMaps = new Vector.<TileMap>(mapCount,true);
               for(j = 0; j < mapCount; )
               {
                  this.insertTileMap(tileMaps,this.parseTileMap(maps[j],layer),j);
                  j++;
               }
               layer.setTileMaps(tileMaps);
            }
            i++;
         }
      }
      
      public function parseTileMap(xml:XML, layer:TileLayer) : TileMap
      {
         var tmap:TileMap = new TileMap(xml.attribute("name"));
         this.tileMaps[tmap.name] = tmap;
         var setName:String = xml.attribute("tileSet");
         var tset:TileSet = this.tileSets[setName];
         if(tset == null)
         {
            trace("Unknown set in LandParser: " + setName);
         }
         tmap.tileSet = tset;
         tmap.layer = layer;
         if(xml.hasOwnProperty("@drawOrder"))
         {
            tmap.drawOrder = xml.attribute("drawOrder");
         }
         if(xml.hasOwnProperty("@tileSize"))
         {
            tmap.setTileSize(xml.attribute("tileSize"));
         }
         if(xml.hasOwnProperty("@drawHits"))
         {
            tmap.drawHits = xml.attribute("drawHits") == "true";
         }
         var rows:int = Math.ceil(this.screenBounds.height / tmap.tileSize);
         var cols:int = Math.ceil(this.screenBounds.width / tmap.tileSize);
         tmap.init(rows,cols);
         tmap.renderers = this.parseRenderers(xml["renderers"].children(),tmap,layer);
         tmap.generators = this.generatorParser.parseGenerators(xml["generators"].children(),tmap,layer);
         return tmap;
      }
      
      public function parseRenderers(xmlList:XMLList, tileMap:TileMap, layer:TileLayer) : Vector.<MapRenderer>
      {
         var child:XML = null;
         var renderer:* = null;
         var s:String = null;
         var i:int = 0;
         var len:int = xmlList.length();
         var renderList:Vector.<MapRenderer> = new Vector.<MapRenderer>();
         var renderContext:RenderContext = layer.getRenderContext();
         for(i = 0; i < len; )
         {
            switch(s = (child = xmlList[i]).name())
            {
               case "terrainRenderer":
                  renderList.push(this.parseTerrainRenderer(child,tileMap,layer));
                  break;
               case "buildingRenderer":
                  renderList.push(new BuildingRenderer(tileMap,renderContext));
                  break;
               case "terrainOutliner":
                  renderList.push(this.parseTerrainOutliner(child,tileMap,layer));
                  break;
               case "buildingOutliner":
                  renderList.push(this.parseBuildingOuliner(child,tileMap,layer));
                  break;
               case "treeRenderer":
                  renderList.push(this.parseTreeRenderer(child,tileMap,layer));
                  break;
               case "decalRenderer":
                  renderList.push(new DecalRenderer(tileMap,renderContext));
                  break;
               case "decalHitRenderer":
                  if(renderContext.drawHits)
                  {
                     renderList.push(new DecalHitRenderer(tileMap,renderContext));
                  }
                  break;
               default:
                  trace("Unknown renderer in LandParser: " + s);
            }
            i++;
         }
         return renderList;
      }
      
      public function parseTreeRenderer(xml:XML, tmap:TileMap, layer:TileLayer) : TreeRenderer
      {
         var r:TreeRenderer = new TreeRenderer(tmap,layer.getRenderContext(),gameData.worldRandoms.randMap);
         if(xml.hasOwnProperty("@drawOutlines"))
         {
            r.drawOutlines = xml.attribute("drawOutlines") == "true";
         }
         if(xml.hasOwnProperty("@sortDetails"))
         {
            r.sortDetails = xml.attribute("sortDetails") == "true";
         }
         return r;
      }
      
      public function parseTerrainRenderer(xml:XML, tileMap:TileMap, layer:TileLayer) : TerrainRenderer
      {
         var r:TerrainRenderer = new TerrainRenderer(tileMap,layer.getRenderContext(),gameData.worldRandoms.randMap);
         if(xml.hasOwnProperty("@drawOutlines"))
         {
            r.drawOutlines = xml.attribute("drawOutlines") == "true";
         }
         return r;
      }
      
      public function parseTerrainOutliner(xml:XML, tmap:TileMap, layer:TileLayer) : TerrainOutliner
      {
         var r:TerrainOutliner = new TerrainOutliner(tmap,layer.getRenderContext());
         if(xml.hasOwnProperty("@strokeSize"))
         {
            r.strokeSize = xml.attribute("strokeSize");
         }
         return r;
      }
      
      public function parseBuildingOuliner(xml:XML, tileMap:TileMap, layer:TileLayer) : BuildingOutliner
      {
         var r:BuildingOutliner = new BuildingOutliner(tileMap,layer.getRenderContext());
         if(xml.hasOwnProperty("@outerLineSize"))
         {
            r.outerLineSize = xml.attribute("outerLineSize");
         }
         if(xml.hasOwnProperty("@innerLineSize"))
         {
            r.innerLineSize = xml.attribute("innerLineSize");
         }
         if(xml.hasOwnProperty("@outerLineColor"))
         {
            r.outerLineColor = xml.attribute("outerLineColor");
         }
         if(xml.hasOwnProperty("@drawHits"))
         {
         }
         return r;
      }
      
      protected function insertTileMap(tileMaps:Vector.<TileMap>, map:TileMap, insertIndex:int) : void
      {
         var nextMap:TileMap = null;
         var i:int = 0;
         for(i = insertIndex - 1; i >= 0; )
         {
            nextMap = tileMaps[i];
            if(nextMap.drawOrder <= map.drawOrder)
            {
               break;
            }
            tileMaps[insertIndex] = nextMap;
            insertIndex--;
            i--;
         }
         tileMaps[insertIndex] = map;
      }
   }
}

