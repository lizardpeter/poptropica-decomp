package game.scenes.lands.shared.tileLib.classes
{
   import engine.ShellApi;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TerrainTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   import game.scenes.lands.shared.util.LandUtils;
   
   public class LandAssetLoader
   {
      
      private var shellApi:ShellApi;
      
      private var gameData:LandGameData;
      
      private var baseAssetURL:String;
      
      public function LandAssetLoader(shell:ShellApi, assetURL:String, gameData:LandGameData)
      {
         super();
         this.baseAssetURL = assetURL;
         this.shellApi = shell;
         this.gameData = gameData;
      }
      
      public function get materialsURL() : String
      {
         return this.baseAssetURL + "materials/";
      }
      
      public function get propsURL() : String
      {
         return this.baseAssetURL + "props/";
      }
      
      public function get detailsURL() : String
      {
         return this.baseAssetURL + "details/";
      }
      
      public function loadSingleTerrain(tileType:TerrainTileType, callback:Function) : void
      {
         var fileName:String = null;
         var loadArray:Array = [];
         this.pushDetailFiles(tileType as TerrainTileType,loadArray);
         if(tileType.viewSourceFile != null && tileType.viewSourceFile != "")
         {
            fileName = this.materialsURL + tileType.viewSourceFile;
            if(loadArray.indexOf(fileName) == -1)
            {
               loadArray.push(fileName);
            }
         }
         this.shellApi.loadFiles(loadArray,Command.create(this.singleTerrainLoaded,tileType,callback));
      }
      
      private function singleTerrainLoaded(tileType:TerrainTileType, callback:Function) : void
      {
         var image:DisplayObjectContainer = null;
         this.initTerrainFiles(tileType);
         if(tileType.viewSourceFile != null)
         {
            image = this.shellApi.getFile(this.materialsURL + tileType.viewSourceFile,false);
            tileType.viewBitmapFill = LandUtils.prepareBitmap(image,image.width,image.height);
            tileType.viewSourceFile = null;
         }
         if(Boolean(callback))
         {
            callback();
         }
      }
      
      public function loadSingleDecal(clipType:ClipTileType, callback:Function) : void
      {
         var swapType:ClipTileType = null;
         if(clipType.viewSourceFile == null || clipType.viewSourceFile == "")
         {
            return;
         }
         clipType.loading = true;
         var spec:TileTypeSpecial = this.gameData.tileSpecials[clipType];
         if(spec && spec.swapTile != 0)
         {
            swapType = (this.gameData.tileSets["decal"] as TileSet).getTypeByCode(spec.swapTile) as ClipTileType;
            if(swapType != null && swapType.viewSourceFile != null && swapType.loading == false)
            {
               this.loadSingleDecal(swapType,null);
            }
         }
         this.shellApi.loadFile(this.propsURL + clipType.viewSourceFile,this.singleDecalLoaded,clipType,callback);
      }
      
      private function singleDecalLoaded(file:MovieClip, clipType:ClipTileType, callback:Function) : void
      {
         clipType.clip = file;
         clipType.loading = false;
         clipType.clip.gotoAndStop(1);
         clipType.viewSourceFile = null;
         if(Boolean(callback))
         {
            callback();
         }
      }
      
      public function loadMapDecals(tileMaps:Dictionary, callback:Function = null) : Boolean
      {
         var tileSet:TileSet = this.gameData.tileSets["decal"];
         if(tileSet.loaded)
         {
            return false;
         }
         var loads:Dictionary = new Dictionary();
         var mustLoad:Boolean = false;
         var tileMap:TileMap = tileMaps["decal"];
         if(tileMap)
         {
            mustLoad = tileMap.findUnloadedTiles(loads,tileSet);
         }
         tileMap = tileMaps["bgdecal"];
         if(tileMap)
         {
            mustLoad = tileMap.findUnloadedTiles(loads,tileSet) || mustLoad;
         }
         if(mustLoad)
         {
            this.loadDecalTypes(loads,callback);
            return true;
         }
         return false;
      }
      
      public function loadDecalTypes(decalTypes:Dictionary, callback:Function = null) : void
      {
         var spec:TileTypeSpecial = null;
         var fileName:String = null;
         var swapType:ClipTileType = null;
         var specials:Dictionary = this.gameData.tileSpecials;
         var decalSet:TileSet = this.gameData.tileSets["decal"];
         var loadArray:Array = [];
         var baseURL:String = this.propsURL;
         var swapTypes:Vector.<ClipTileType> = new Vector.<ClipTileType>();
         for(var clipType:ClipTileType in decalTypes)
         {
            if(!(clipType.viewSourceFile == null || clipType.loading))
            {
               clipType.loading = true;
               spec = specials[clipType];
               if(spec && spec.swapTile != 0)
               {
                  swapType = decalSet.getTypeByCode(spec.swapTile) as ClipTileType;
                  if(swapType != null && swapType.loading == false)
                  {
                     swapTypes.push(swapType);
                  }
               }
               fileName = baseURL + clipType.viewSourceFile;
               if(loadArray.indexOf(fileName) == -1)
               {
                  loadArray.push(fileName);
               }
            }
         }
         if(loadArray.length > 0)
         {
            this.shellApi.loadFiles(loadArray,Command.create(this.decalFilesLoaded,decalTypes,callback));
         }
         else if(Boolean(callback))
         {
            callback();
         }
         if(swapTypes.length > 0)
         {
            this.loadDecalVector(swapTypes,false);
         }
      }
      
      public function loadDecalVector(decalTypes:Vector.<ClipTileType>, loadSwaps:Boolean = true, callback:Function = null) : void
      {
         var spec:TileTypeSpecial = null;
         var swapList:Vector.<ClipTileType> = undefined;
         var fileName:String = null;
         var clipType:ClipTileType = null;
         var i:int = 0;
         var swapType:ClipTileType = null;
         var specials:Dictionary = this.gameData.tileSpecials;
         var decalSet:TileSet = this.gameData.tileSets["decal"];
         var loadArray:Array = [];
         var baseURL:String = this.propsURL;
         if(loadSwaps)
         {
            swapList = new Vector.<ClipTileType>();
         }
         var len:int = int(decalTypes.length);
         for(i = 0; i < len; )
         {
            clipType = decalTypes[i];
            if(clipType.viewSourceFile != null)
            {
               clipType.loading = true;
               if(loadSwaps)
               {
                  spec = specials[clipType];
                  if(spec && spec.swapTile != 0)
                  {
                     swapType = decalSet.getTypeByCode(spec.swapTile) as ClipTileType;
                     if(swapType != null && swapType.loading == false)
                     {
                        swapType.loading = true;
                        swapList.push(swapType);
                     }
                  }
               }
               fileName = baseURL + clipType.viewSourceFile;
               if(loadArray.indexOf(fileName) == -1)
               {
                  loadArray.push(fileName);
               }
            }
            i++;
         }
         if(loadArray.length > 0)
         {
            this.shellApi.loadFiles(loadArray,Command.create(this.vectorDecalsLoaded,decalTypes,callback));
         }
         else if(Boolean(callback))
         {
            callback();
         }
         if(swapList && swapList.length > 0)
         {
            this.loadDecalVector(swapList,false);
         }
      }
      
      public function loadTileFiles(onTilesLoaded:Function = null) : void
      {
         var tileTypes:Vector.<TileType> = undefined;
         var tileType:TileType = null;
         var fileName:String = null;
         var i:int = 0;
         var loadArray:Array = [];
         var baseURL:String = this.materialsURL;
         var tileSets:Dictionary = this.gameData.tileSets;
         for each(var tileSet:TileSet in tileSets)
         {
            tileTypes = tileSet.tileTypes;
            for(i = tileTypes.length - 1; i >= 0; i--)
            {
               tileType = tileTypes[i];
               if(tileType is TerrainTileType)
               {
                  this.pushDetailFiles(tileType as TerrainTileType,loadArray);
               }
               else if(tileType is ClipTileType)
               {
                  continue;
               }
               if(tileType.viewSourceFile != null && tileType.viewSourceFile != "")
               {
                  fileName = baseURL + tileType.viewSourceFile;
                  if(loadArray.indexOf(fileName) == -1)
                  {
                     loadArray.push(fileName);
                  }
               }
            }
         }
         if(loadArray.length > 0)
         {
            this.shellApi.loadFiles(loadArray,this.tileFilesLoaded,onTilesLoaded);
         }
         else if(Boolean(onTilesLoaded))
         {
            onTilesLoaded();
         }
      }
      
      protected function pushDecalFiles(data:ClipTileType, loadArray:Array) : void
      {
         if(data.viewSourceFile == null || data.viewSourceFile == "")
         {
            return;
         }
         var fileName:String = this.propsURL + data.viewSourceFile;
         if(loadArray.indexOf(fileName) == -1)
         {
            loadArray.push(fileName);
         }
      }
      
      public function pushDetailFiles(data:TerrainTileType, loadArray:Array) : void
      {
         var fileName:String = null;
         var baseURL:String = this.detailsURL;
         if(data.details != null)
         {
            for each(var detail:DetailType in data.details)
            {
               if(detail.clip == null)
               {
                  fileName = baseURL + detail.url;
                  if(loadArray.indexOf(fileName) == -1)
                  {
                     loadArray.push(fileName);
                  }
               }
            }
         }
      }
      
      protected function decalFilesLoaded(decalTypes:Dictionary, callback:Function) : void
      {
         for each(var clipType:ClipTileType in decalTypes)
         {
            if(clipType.loading)
            {
               this.initClipTile(clipType);
            }
         }
         if(Boolean(callback))
         {
            callback();
         }
         this.shellApi.fileManager.clearCache();
      }
      
      protected function vectorDecalsLoaded(decalTypes:Vector.<ClipTileType>, callback:Function) : void
      {
         var clipType:ClipTileType = null;
         var i:int = 0;
         for(i = decalTypes.length - 1; i >= 0; )
         {
            clipType = decalTypes[i];
            if(clipType.loading)
            {
               this.initClipTile(clipType);
            }
            i--;
         }
         if(Boolean(callback))
         {
            callback();
         }
         this.shellApi.fileManager.clearCache();
      }
      
      protected function tileFilesLoaded(onAssetsLoaded:Function) : void
      {
         var tileTypes:Vector.<TileType> = undefined;
         var tileType:TileType = null;
         var fileName:* = null;
         var image:DisplayObjectContainer = null;
         var i:int = 0;
         var baseURL:String = this.materialsURL;
         for each(var tileSet:TileSet in this.gameData.tileSets)
         {
            tileTypes = tileSet.tileTypes;
            for(i = tileTypes.length - 1; i >= 0; i--)
            {
               tileType = tileTypes[i];
               if(tileType is TerrainTileType)
               {
                  this.initTerrainFiles(tileType as TerrainTileType);
               }
               else if(tileType is ClipTileType)
               {
                  continue;
               }
               if(tileType.viewSourceFile != null)
               {
                  image = this.shellApi.getFile(baseURL + tileType.viewSourceFile,false);
                  tileType.viewBitmapFill = LandUtils.prepareBitmap(image,image.width,image.height);
                  tileType.viewSourceFile = null;
               }
            }
         }
         if(Boolean(onAssetsLoaded))
         {
            onAssetsLoaded();
         }
         this.shellApi.fileManager.clearCache();
      }
      
      private function initClipTile(data:ClipTileType) : void
      {
         data.loading = false;
         if(data.viewSourceFile)
         {
            data.clip = this.shellApi.getFile(this.propsURL + data.viewSourceFile,false);
            data.clip.gotoAndStop(1);
            data.viewSourceFile = null;
         }
      }
      
      private function initTerrainFiles(data:TerrainTileType) : void
      {
         if(data.details)
         {
            for each(var detail:DetailType in data.details)
            {
               if(detail.clip == null)
               {
                  detail.setClip(this.shellApi.getFile(this.detailsURL + detail.url,false));
               }
            }
         }
      }
   }
}

