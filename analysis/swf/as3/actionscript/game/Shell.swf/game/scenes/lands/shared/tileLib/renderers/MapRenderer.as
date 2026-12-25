package game.scenes.lands.shared.tileLib.renderers
{
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.painters.RenderContext;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   
   public class MapRenderer
   {
      
      protected var tileMap:TileMap;
      
      protected var tileSet:TileSet;
      
      protected var renderContext:RenderContext;
      
      public var tileSize:int = 32;
      
      public function MapRenderer(map:TileMap, rc:RenderContext = null)
      {
         super();
         this.tileMap = map;
         this.tileSize = map.tileSize;
         this.tileSet = map.tileSet;
         if(rc)
         {
            this.renderContext = rc;
         }
      }
      
      public function render() : void
      {
      }
      
      public function renderArea(eraseRect:Rectangle) : void
      {
      }
      
      public function renderable(tile:LandTile) : Boolean
      {
         if(this.tileSet.getTypeByCode(tile.type) == null)
         {
            return false;
         }
         return true;
      }
      
      public function setTileMap(map:TileMap) : void
      {
         this.tileMap = map;
         this.tileSize = map.tileSize;
      }
      
      public function prepareTemplate(templateMap:TileMap, templateView:BitmapData) : void
      {
         this.tileMap = templateMap;
      }
      
      public function setRenderContext(rc:RenderContext) : void
      {
         this.renderContext = rc;
      }
      
      public function destroy() : void
      {
      }
   }
}

