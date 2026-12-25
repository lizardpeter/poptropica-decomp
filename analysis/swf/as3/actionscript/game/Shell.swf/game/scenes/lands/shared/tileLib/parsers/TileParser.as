package game.scenes.lands.shared.tileLib.parsers
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.LandGameData;
   import game.scenes.lands.shared.classes.TileTypeSpecial;
   import game.scenes.lands.shared.tileLib.classes.BiomeTileSwapper;
   import game.scenes.lands.shared.tileLib.classes.DetailType;
   import game.scenes.lands.shared.tileLib.classes.TileSetSwapList;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.BuildingTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TerrainTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class TileParser
   {
      
      private var tileSets:Dictionary;
      
      private var tileSwapper:BiomeTileSwapper;
      
      private var tileSpecials:Dictionary;
      
      public var useLayerProps:Boolean = true;
      
      private var gameData:LandGameData;
      
      public function TileParser(gameData:LandGameData)
      {
         super();
         this.tileSets = gameData.tileSets;
         this.gameData = gameData;
         if(gameData.tileSwapper != null)
         {
            this.tileSwapper = gameData.tileSwapper;
         }
         else
         {
            this.tileSwapper = gameData.tileSwapper = new BiomeTileSwapper();
         }
         this.tileSpecials = gameData.tileSpecials;
      }
      
      public function parse(xml:XML) : void
      {
         var child:* = null;
         var tileSet:TileSet = null;
         var i:int = 0;
         var xmlList:XMLList = xml.child("tileSet");
         var len:int = xmlList.length();
         for(i = 0; i < len; )
         {
            tileSet = this.parseTileSet(xmlList[i]);
            i++;
         }
      }
      
      public function parseBiomeSets(xml:XML, biome:String) : void
      {
         var child:* = null;
         var i:int = 0;
         var xmlList:XMLList = xml.child("tileSet");
         var len:int = xmlList.length();
         for(i = 0; i < len; )
         {
            this.parseBiomeTileSet(xmlList[i],biome);
            i++;
         }
      }
      
      private function getTileSet(setName:String) : TileSet
      {
         var tset:TileSet = this.tileSets[setName];
         if(tset)
         {
            return tset;
         }
         tset = new TileSet();
         tset.name = setName;
         this.tileSets[setName] = tset;
         return tset;
      }
      
      private function parseBiomeTileSet(xml:XML, biome:String) : void
      {
         var setName:String = xml.attribute("name");
         var tileSet:TileSet = this.tileSets[setName];
         if(tileSet == null)
         {
            return;
         }
         var swapSet:TileSetSwapList = this.tileSwapper.getSwapSet(biome,tileSet);
         swapSet.addSwapTypes(this.parseTypeList(xml));
      }
      
      private function parseTileSet(xml:XML) : TileSet
      {
         var tileSet:TileSet = this.getTileSet(xml.attribute("name"));
         tileSet.setType = xml.attribute("type");
         if(xml.hasOwnProperty("@allowMixedTiles"))
         {
            tileSet.allowMixedTiles = xml.attribute("allowMixedTiles") == "true";
         }
         tileSet.tileTypes = this.parseTypeList(xml);
         var childList:XMLList = xml.child("biome");
         if(childList.length() > 0)
         {
            this.parseBiomeSwaps(childList,tileSet);
         }
         return tileSet;
      }
      
      private function parseTypeList(xml:XML) : Vector.<TileType>
      {
         var tileTypes:Vector.<TileType> = new Vector.<TileType>();
         var childList:XMLList = xml.child("tileType");
         if(childList.length() > 0)
         {
            this.parseBasicTypes(childList,tileTypes);
            return tileTypes;
         }
         childList = xml.child("terrain");
         if(childList.length() > 0)
         {
            this.parseTerrainTypes(childList,tileTypes);
            return tileTypes;
         }
         childList = xml.child("material");
         if(childList.length() > 0)
         {
            this.parseBuildingTypes(childList,tileTypes);
            return tileTypes;
         }
         childList = xml.child("clipType");
         if(childList.length() > 0)
         {
            this.parseClipTypes(childList,tileTypes);
            return tileTypes;
         }
         return tileTypes;
      }
      
      private function parseSpecial(xml:XML, tileType:TileType) : void
      {
         var special:TileTypeSpecial = new TileTypeSpecial();
         var specType:String = special.specialType = xml.attribute("type");
         if(specType == "swap")
         {
            special.clickable = true;
            special.swapTile = xml.attribute("id");
            if(xml.hasOwnProperty("@dx"))
            {
               special.offsetX = xml.attribute("dx");
            }
            if(xml.hasOwnProperty("@dy"))
            {
               special.offsetY = xml.attribute("dy");
            }
         }
         else if(specType == "trap")
         {
            special.clickable = false;
            special.swapTile = xml.attribute("id");
            if(xml.hasOwnProperty("@dx"))
            {
               special.offsetX = xml.attribute("dx");
            }
            if(xml.hasOwnProperty("@dy"))
            {
               special.offsetY = xml.attribute("dy");
            }
         }
         else if(specType == "food")
         {
            special.clickable = true;
         }
         else if(specType == "race_start")
         {
            special.clickable = true;
         }
         else if(specType == "race_finish")
         {
            special.clickable = true;
         }
         else if(specType == "cannon")
         {
            special.clickable = true;
         }
         if(xml.hasOwnProperty("@bonus"))
         {
            special.bonus = xml.attribute("bonus");
         }
         if(xml.hasOwnProperty("@refund"))
         {
            special.refund = xml.@refund;
         }
         if(xml.hasOwnProperty("@sound"))
         {
            special.sound = xml.attribute("sound");
         }
         this.tileSpecials[tileType] = special;
      }
      
      private function parseBiomeSwaps(biomeList:XMLList, curSet:TileSet) : void
      {
         var data:* = null;
         var biomeSwapNode:XML = null;
         var tileSetSwap:TileSetSwapList = null;
         var i:int = 0;
         var len:int = biomeList.length();
         for(i = 0; i < len; )
         {
            biomeSwapNode = biomeList[i];
            tileSetSwap = this.tileSwapper.createSetSwap(biomeSwapNode.attribute("name"),curSet);
            tileSetSwap.setSwapTypes(this.parseTypeList(biomeSwapNode));
            i++;
         }
      }
      
      private function parseBasicTypes(childList:XMLList, tileTypes:Vector.<TileType>) : void
      {
         var data:TileType = null;
         var i:int = 0;
         var len:int = childList.length();
         var nxt:int = int(tileTypes.length);
         tileTypes.length += len;
         for(i = 0; i < len; )
         {
            data = new TileType();
            this.parseTileType(childList[i],data);
            this.insertTileType(tileTypes,data,nxt + i);
            i++;
         }
      }
      
      private function parseClipTypes(childList:XMLList, tileTypes:Vector.<TileType>) : void
      {
         var data:ClipTileType = null;
         var i:int = 0;
         var len:int = childList.length();
         var nxt:int = int(tileTypes.length);
         tileTypes.length += len;
         for(i = 0; i < len; )
         {
            data = new ClipTileType();
            this.parseClipTileType(childList[i],data);
            this.insertTileType(tileTypes,data,nxt + i);
            i++;
         }
      }
      
      private function parseBuildingTypes(childList:XMLList, tileTypes:Vector.<TileType>) : void
      {
         var data:BuildingTileType = null;
         var i:int = 0;
         var len:int = childList.length();
         var nxt:int = int(tileTypes.length);
         tileTypes.length += len;
         for(i = 0; i < len; )
         {
            data = new BuildingTileType();
            this.insertTileType(tileTypes,this.parseBuildingType(childList[i],data),nxt + i);
            i++;
         }
      }
      
      private function parseTerrainTypes(childList:XMLList, tileTypes:Vector.<TileType>) : void
      {
         var data:TerrainTileType = null;
         var i:int = 0;
         var len:int = childList.length();
         var nxt:int = int(tileTypes.length);
         tileTypes.length += len;
         for(i = 0; i < len; )
         {
            data = new TerrainTileType();
            this.insertTileType(tileTypes,this.parseTerrainType(childList[i],data),nxt + i);
            i++;
         }
      }
      
      public function parseTileType(node:XML, data:TileType) : void
      {
         if(node.hasOwnProperty("@type"))
         {
            data.type = node.attribute("type");
         }
         if(node.hasOwnProperty("@name"))
         {
            data.name = node.attribute("name");
         }
         if(node.hasOwnProperty("@drawHits"))
         {
            data.drawHits = node.attribute("drawHits") == "true";
         }
         if(node.hasOwnProperty("@drawBorder"))
         {
            data.drawBorder = node.attribute("drawBorder") == "true";
         }
         if(node.hasOwnProperty("@fillHits"))
         {
            data.fillHits = node.attribute("fillHits") == "true";
         }
         if(node.hasOwnProperty("@canMine"))
         {
            data.allowMining = node.attribute("canMine") == "true";
         }
         if(node.hasOwnProperty("@unbreakable"))
         {
            data.unbreakable = true;
         }
         if(node.hasOwnProperty("@canEdit"))
         {
            data.allowEdit = node.attribute("canEdit") == "true";
         }
         if(node.hasOwnProperty("hitCeilingColor"))
         {
            data.hitCeilingColor = node.hitCeilingColor;
         }
         if(node.hasOwnProperty("hitGroundColor"))
         {
            data.hitGroundColor = node.hitGroundColor;
         }
         if(node.hasOwnProperty("hitWallColor"))
         {
            data.hitWallColor = node.hitWallColor;
         }
         if(node.hasOwnProperty("@level"))
         {
            data.level = node.attribute("level");
         }
         if(node.hasOwnProperty("@drawOrder"))
         {
            data.drawOrder = node.attribute("drawOrder");
         }
         if(node.hasOwnProperty("viewLineColor"))
         {
            data.viewLineColor = node.viewLineColor;
         }
         if(node.hasOwnProperty("viewLineSize"))
         {
            if(this.useLayerProps)
            {
               this.makeLayerProp(data,node.viewLineSize[0],"viewLineSize");
            }
            else
            {
               data.viewLineSize = node.viewLineSize;
            }
         }
         if(node.hasOwnProperty("viewLineAlpha"))
         {
            data.viewLineAlpha = node.viewLineAlpha;
         }
         if(node.hasOwnProperty("viewBitmapFill"))
         {
            data.viewSourceFile = node.viewBitmapFill;
         }
         if(node.hasOwnProperty("special"))
         {
            this.parseSpecial(node.special[0],data);
         }
      }
      
      public function parseClipTileType(node:XML, data:ClipTileType) : TileType
      {
         this.parseTileType(node,data);
         if(node.hasOwnProperty("clip"))
         {
            data.viewSourceFile = node.clip;
         }
         if(node.hasOwnProperty("cost"))
         {
            data.cost = node.cost;
         }
         if(node.hasOwnProperty("hitFillColor"))
         {
            data.hitFillColor = node.hitFillColor;
         }
         else
         {
            data.hitFillColor = data.hitGroundColor;
         }
         return data;
      }
      
      public function parseBuildingType(node:XML, data:BuildingTileType) : BuildingTileType
      {
         var child:* = null;
         this.parseTileType(node,data);
         if(node.hasOwnProperty("innerLineSize"))
         {
            data.innerLineSize = node.innerLineSize;
         }
         if(node.hasOwnProperty("outerLineSize"))
         {
            data.outerLineSize = node.outerLineSize;
         }
         if(node.hasOwnProperty("innerLineColor"))
         {
            data.innerLineColor = node.innerLineColor;
         }
         if(node.hasOwnProperty("outerLineColor"))
         {
            data.outerLineColor = node.outerLineColor;
         }
         return data;
      }
      
      public function parseTerrainType(node:XML, data:TerrainTileType) : TerrainTileType
      {
         var child:XML = null;
         this.parseTileType(node,data);
         if(node.hasOwnProperty("viewHilite"))
         {
            child = node.viewHilite[0];
            data.useHilite = true;
            if(child.hasOwnProperty("alpha"))
            {
               data.hiliteAlpha = child.alpha;
            }
            if(child.hasOwnProperty("size"))
            {
               data.hiliteSize = child.size;
            }
            if(child.hasOwnProperty("angle"))
            {
               data.hiliteAngle = child.angle;
            }
         }
         if(node.hasOwnProperty("details"))
         {
            data.details = this.parseDetails(node.details[0].child("detail"),data);
         }
         return data;
      }
      
      public function parseDetails(xmlList:XMLList, data:TerrainTileType) : Dictionary
      {
         var node:XML = null;
         var xmlSides:String = null;
         var detail:DetailType = null;
         var i:int = 0;
         var len:int = xmlList.length();
         var details:Dictionary = new Dictionary();
         var sides:uint = 0;
         for(i = 0; i < len; )
         {
            node = xmlList[i];
            detail = new DetailType(node.attribute("url"));
            if(node.hasOwnProperty("@minDetails"))
            {
               detail.minDetails = node.attribute("minDetails");
            }
            if(node.hasOwnProperty("@maxDetails"))
            {
               detail.maxDetails = node.attribute("maxDetails");
            }
            sides = 0;
            xmlSides = node.attribute("sides");
            if(xmlSides.indexOf("top") != -1)
            {
               sides += 1;
               details[1] = detail;
            }
            if(xmlSides.indexOf("sides") != -1)
            {
               sides += 8 + 2;
               details[8] = detail;
            }
            if(xmlSides.indexOf("bottom") != -1)
            {
               sides += 4;
               details[4] = detail;
            }
            detail.sides = sides;
            i++;
         }
         return details;
      }
      
      private function makeLayerProp(tileType:TileType, node:XML, varName:String) : void
      {
         if(node.hasOwnProperty("@fg"))
         {
            this.gameData.getFGLayer().addLayerProp(tileType,varName,node.attribute("fg"));
         }
         if(node.hasOwnProperty("@bg"))
         {
            this.gameData.getBGLayer().addLayerProp(tileType,varName,node.attribute("bg"));
         }
         tileType[varName] = node;
      }
      
      protected function insertTileType(tileTypes:Vector.<TileType>, type:TileType, insertIndex:int) : void
      {
         var nextType:TileType = null;
         var i:int = 0;
         for(i = insertIndex - 1; i >= 0; )
         {
            nextType = tileTypes[i];
            if(nextType.drawOrder > type.drawOrder)
            {
               break;
            }
            tileTypes[insertIndex] = nextType;
            insertIndex--;
            i--;
         }
         tileTypes[insertIndex] = type;
      }
   }
}

