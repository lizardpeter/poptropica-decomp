package game.scenes.lands.adMixed1
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scene.template.CameraGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.SkyRenderer;
   import game.scenes.lands.shared.tileLib.classes.LandAssetLoader;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.painters.TerrainPainter;
   import game.scenes.lands.shared.tileLib.parsers.LandParser;
   import game.scenes.lands.shared.tileLib.parsers.TileParser;
   import game.scenes.lands.shared.tileLib.tileTypes.TerrainTileType;
   import game.util.AudioUtils;
   
   public class AdMixed1 extends PlatformerGameScene
   {
      
      private var curBiome:String;
      
      private var worldTime:Number;
      
      private var skyRenderer:SkyRenderer;
      
      private var biomeLoaded:Boolean = false;
      
      private var randMap:RandomMap;
      
      private var terrainMap:RandomMap;
      
      private var grassType:TerrainTileType;
      
      private var assetLoader:LandAssetLoader;
      
      private var maxYOffset:Number = 20;
      
      private var sectionLength:Number = 80;
      
      public function AdMixed1()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/lands/adMixed1/";
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.allowLayerGrid = false;
         super.addChildGroup(cameraGroup);
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         this.loadCurBiome();
      }
      
      private function loadCurBiome() : void
      {
         var cacheObj:Object = this.shellApi.getUserField("realmsCache",this.shellApi.island);
         if(cacheObj == null)
         {
            shellApi.logWWW("no LSO data");
            super.loaded();
            return;
         }
         this.curBiome = cacheObj.curBiome;
         if(this.curBiome == null)
         {
            shellApi.logWWW("no biome found");
            super.loaded();
            return;
         }
         this.worldTime = cacheObj.worldTime;
         this.randMap = new RandomMap(cacheObj.sceneSeed,128,128);
         this.randMap.makeNoise();
         this.terrainMap = new RandomMap(cacheObj.curSeed,128,128);
         this.terrainMap.makeOffsetPerlin(new Point(cacheObj.perlinOffsetX,0),64,64);
         super.shellApi.loadFile(super.shellApi.dataPrefix + "scenes/lands/biomes/" + this.curBiome + ".xml",this.biomeDataLoaded);
      }
      
      private function biomeDataLoaded(xml:XML) : void
      {
         if(xml == null || xml == "")
         {
            super.loaded();
            return;
         }
         var gameData:LandGameData = new LandGameData();
         var parser:LandParser = new LandParser(null,gameData);
         this.initSkyRenderer();
         if(this.skyRenderer != null)
         {
            parser.parseSky(xml.child("sky")[0]);
            this.skyRenderer.setSkyColors(gameData.biomeData.topSkyColors,gameData.biomeData.bottomSkyColors);
            gameData.clock.setStartTime(this.worldTime);
            this.skyRenderer.redraw(gameData.clock,this.terrainMap);
         }
         var terrainList:* = xml.descendants("terrain");
         if(!terrainList || terrainList.length() == 0)
         {
            super.loaded();
            return;
         }
         var grassList:* = terrainList.(@type == "4");
         if(grassList != null && grassList.length() != 0)
         {
            terrainList = grassList;
         }
         var tileParser:TileParser = new TileParser(gameData);
         tileParser.useLayerProps = false;
         this.grassType = new TerrainTileType();
         tileParser.parseTerrainType(terrainList[0],this.grassType);
         this.assetLoader = new LandAssetLoader(this.shellApi,this.shellApi.assetPrefix + "scenes/lands/",gameData);
         this.assetLoader.loadSingleTerrain(this.grassType,this.onTileLoaded);
      }
      
      private function onTileLoaded() : void
      {
         var painter:TerrainPainter = this.getTerrainPainter();
         if(painter == null)
         {
            super.loaded();
            return;
         }
         this.drawTerrain(painter,this.makeTerrainPoints());
         this.biomeLoaded = true;
         super.loaded();
      }
      
      private function drawTerrain(painter:TerrainPainter, points:Vector.<Point>) : void
      {
         var nxt:Point = null;
         var i:int = 0;
         painter.startPaintBatch();
         painter.startPaintType(this.grassType);
         var pt:Point = points[0];
         var drawPt:Point = new Point();
         painter.startStroke(pt.x,pt.y);
         var max:int = points.length - 3;
         var topBorder:uint = 1;
         for(i = 1; i <= max; )
         {
            nxt = points[i];
            painter.curveStroke(pt,(pt.x + nxt.x) / 2,(pt.y + nxt.y) / 2,topBorder);
            pt = nxt;
            i++;
         }
         painter.curveStroke(pt,pt.x,pt.y,topBorder);
         pt = points[++max];
         painter.curveStroke(pt,pt.x,pt.y,2);
         pt = points[++max];
         painter.curveStroke(pt,pt.x,pt.y,4);
         painter.endPaintType();
         painter.endPaintBatch();
      }
      
      private function getTerrainPainter() : TerrainPainter
      {
         var bgEntity:Entity = this.getEntityById("backgroundtwo");
         var display:Display = bgEntity.get(Display) as Display;
         var renderContext:RenderContext = new RenderContext(display.bitmapWrapper.bitmap.bitmapData);
         renderContext.init();
         var paintRect:Rectangle = renderContext.viewPaintRect;
         paintRect.width = this.sceneData.cameraLimits.width;
         paintRect.height = this.sceneData.cameraLimits.height;
         return new TerrainPainter(false,renderContext,this.randMap);
      }
      
      private function makeTerrainPoints() : Vector.<Point>
      {
         var bounds:Rectangle = this.sceneData.cameraLimits;
         var baseY:Number = this.sceneData.bounds.bottom - this.maxYOffset - 4;
         var curX:Number = -20;
         var endX:Number = bounds.width + 20;
         var segment:int = 0;
         var points:Vector.<Point> = new Vector.<Point>();
         var pt:Point = new Point(curX,baseY);
         while(curX < endX)
         {
            points.push(pt);
            curX = (segment + this.randMap.getRandom()) * this.sectionLength;
            segment++;
            pt = new Point(curX,baseY + (2 * this.randMap.getRandom() - 1) * this.maxYOffset);
         }
         pt.y = baseY;
         points.push(pt);
         points.push(new Point(curX,bounds.bottom + 10));
         points.push(new Point(-20,bounds.bottom + 10));
         return points;
      }
      
      private function initSkyRenderer() : void
      {
         var bdEntity:Entity = this.getEntityById("backdrop");
         if(bdEntity == null)
         {
            return;
         }
         var display:Display = bdEntity.get(Display) as Display;
         if(!display)
         {
            return;
         }
         var bm:BitmapData = display.bitmapWrapper.bitmap.bitmapData;
         this.skyRenderer = new SkyRenderer(bm);
         this.skyRenderer.init(this.randMap);
      }
      
      public function setBiomeAmbientSound() : void
      {
         var myUrl:String = "realms_" + this.curBiome + ".mp3";
         AudioUtils.play(this,"ambient/" + myUrl,1,true,["fade","ambient"],"sceneSound");
      }
   }
}

