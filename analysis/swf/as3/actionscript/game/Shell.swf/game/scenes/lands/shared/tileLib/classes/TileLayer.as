package game.scenes.lands.shared.tileLib.classes
{
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   
   public class TileLayer
   {
      
      public var name:String;
      
      protected var tileMaps:Vector.<TileMap>;
      
      protected var tileEraseRect:Rectangle;
      
      private var renderContext:RenderContext;
      
      public var randOffset:int = 0;
      
      public var layerProps:Vector.<TileLayerProp>;
      
      public function TileLayer(layerName:String, rc:RenderContext)
      {
         super();
         this.name = layerName;
         this.layerProps = new Vector.<TileLayerProp>();
         this.tileEraseRect = new Rectangle();
         this.renderContext = rc;
      }
      
      public function render() : void
      {
         var tmap:TileMap = null;
         var renders:int = 0;
         var i:int = 0;
         var j:int = 0;
         this.resetLayerProps();
         this.renderContext.clearContext();
         var len:int = int(this.tileMaps.length);
         for(i = 0; i < len; )
         {
            tmap = this.tileMaps[i];
            renders = int(tmap.renderers.length);
            for(j = 0; j < renders; )
            {
               tmap.renderers[j].render();
               j++;
            }
            i++;
         }
      }
      
      public function renderReview() : void
      {
         var tmap:TileMap = null;
         var renders:int = 0;
         var i:int = 0;
         var j:int = 0;
         var len:int = int(this.tileMaps.length);
         for(i = 0; i < len; )
         {
            tmap = this.tileMaps[i];
            renders = int(tmap.renderers.length);
            for(j = 0; j < renders; )
            {
               tmap.renderers[j].render();
               j++;
            }
            i++;
         }
      }
      
      public function renderArea(updateRect:Rectangle) : void
      {
         var renders:int = 0;
         var tmap:TileMap = null;
         var i:int = 0;
         var j:int = 0;
         this.resetLayerProps();
         this.setEraseRect(updateRect);
         var len:int = int(this.tileMaps.length);
         for(i = 0; i < len; )
         {
            tmap = this.tileMaps[i];
            renders = int(tmap.renderers.length);
            for(j = 0; j < renders; )
            {
               tmap.renderers[j].renderArea(this.tileEraseRect);
               j++;
            }
            i++;
         }
      }
      
      protected function setEraseRect(updateRect:Rectangle) : void
      {
         this.tileEraseRect.setTo(updateRect.x - 128,updateRect.y - 128,updateRect.width + 256,updateRect.height + 256);
         if(this.tileEraseRect.x < 0)
         {
            this.tileEraseRect.width += this.tileEraseRect.x;
            this.tileEraseRect.x = 0;
         }
         if(this.tileEraseRect.y < 0)
         {
            this.tileEraseRect.height += this.tileEraseRect.y;
            this.tileEraseRect.y = 0;
         }
         this.renderContext.clearMapRect(this.tileEraseRect);
      }
      
      public function setTileMaps(maps:Vector.<TileMap>) : void
      {
         this.tileMaps = maps;
      }
      
      public function getMapWithSet(tileSet:TileSet) : TileMap
      {
         var i:int = 0;
         for(i = this.tileMaps.length - 1; i >= 0; )
         {
            if(this.tileMaps[i].tileSet == tileSet)
            {
               return this.tileMaps[i];
            }
            i--;
         }
         return null;
      }
      
      public function addLayerProp(obj:*, propName:String, value:*) : void
      {
         this.layerProps.push(new TileLayerProp(obj,propName,value));
      }
      
      public function resetLayerProps() : void
      {
         var prop:TileLayerProp = null;
         var i:int = 0;
         for(i = this.layerProps.length - 1; i >= 0; )
         {
            prop = this.layerProps[i];
            prop.obj[prop.prop] = prop.value;
            i--;
         }
      }
      
      public function isEmpty(r:int, c:int) : Boolean
      {
         var tmap:TileMap = null;
         var i:int = 0;
         for(i = this.tileMaps.length - 1; i >= 0; )
         {
            tmap = this.tileMaps[i];
            if(tmap.tileSize == 32)
            {
               if(this.tileMaps[i].getTileType(r,c) != 0)
               {
                  return false;
               }
            }
            else if(this.tileMaps[i].getTileType(r / 2,c / 2) != 0)
            {
               return false;
            }
            i--;
         }
         return true;
      }
      
      public function findBiggestTiles() : TileMap
      {
         var biggest:TileMap = null;
         var i:int = 0;
         var tileSize:int = 0;
         for(i = this.tileMaps.length - 1; i >= 0; )
         {
            if(this.tileMaps[i].tileSize > tileSize)
            {
               biggest = this.tileMaps[i];
               tileSize = biggest.tileSize;
            }
            i--;
         }
         return biggest;
      }
      
      public function getMapByName(name:String) : TileMap
      {
         var i:int = 0;
         for(i = 0; i < this.tileMaps.length; )
         {
            if(this.tileMaps[i].name == name)
            {
               return this.tileMaps[i];
            }
            i++;
         }
         return null;
      }
      
      public function getRenderContext() : RenderContext
      {
         return this.renderContext;
      }
      
      public function getMaps() : Vector.<TileMap>
      {
         return this.tileMaps;
      }
      
      public function reset() : void
      {
         var i:int = 0;
         for(i = this.tileMaps.length - 1; i >= 0; )
         {
            this.tileMaps[i].destroy();
            i--;
         }
         this.tileMaps = null;
         this.layerProps.length = 0;
      }
      
      public function destroy() : void
      {
         var i:int = 0;
         this.renderContext.viewBitmap.dispose();
         if(this.tileMaps != null)
         {
            for(i = this.tileMaps.length - 1; i >= 0; )
            {
               this.tileMaps[i].destroy();
               i--;
            }
         }
         this.tileMaps = null;
         this.layerProps.length = 0;
         this.layerProps = null;
      }
   }
}

