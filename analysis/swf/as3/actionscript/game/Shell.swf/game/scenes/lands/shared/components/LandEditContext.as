package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import game.scenes.lands.shared.tileLib.TileMap;
   import game.scenes.lands.shared.tileLib.classes.TileLayer;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   import org.osflash.signals.Signal;
   
   public class LandEditContext extends Component
   {
      
      public var onEditModeChanged:Signal;
      
      public var curLayer:TileLayer;
      
      public var curTileType:TileType;
      
      public var flipped:Boolean;
      
      public var curTileMap:TileMap;
      
      public var curTileSize:int;
      
      public var isPainting:Boolean;
      
      public var useLargeBrush:Boolean = false;
      
      public var toggleDelete:Boolean;
      
      public var charMoveDelay:uint = 0;
      
      private var _curEditMode:uint;
      
      public function LandEditContext()
      {
         super();
         this.onEditModeChanged = new Signal(uint);
         this.curEditMode = 1;
      }
      
      final public function get curEditMode() : uint
      {
         return this._curEditMode;
      }
      
      final public function set curEditMode(newMode:uint) : void
      {
         if(newMode == this._curEditMode)
         {
            return;
         }
         this._curEditMode = newMode;
         this.onEditModeChanged.dispatch(newMode);
      }
      
      public function setCurLayer(layer:TileLayer) : void
      {
         this.curLayer = layer;
         if(this.curTileMap != null)
         {
            this.curTileMap = this.curLayer.getMapWithSet(this.curTileMap.tileSet);
            if(this.curTileMap == null)
            {
               this.curTileType = null;
            }
         }
      }
      
      public function setCurTileMap(tileMap:TileMap) : void
      {
         this.curTileSize = tileMap.tileSize;
         this.curTileMap = tileMap;
      }
      
      public function getCurBrushSize() : int
      {
         if(this.useLargeBrush)
         {
            return 2 * this.curTileSize;
         }
         return this.curTileSize;
      }
   }
}

