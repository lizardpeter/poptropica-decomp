package game.scenes.lands.shared.tileLib.classes
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.TypeSelector;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class TileSetSwapList
   {
      
      private var _tileSet:TileSet;
      
      private var swapTypes:Vector.<TileType>;
      
      public function TileSetSwapList(targetSet:TileSet)
      {
         super();
         this._tileSet = targetSet;
         this.swapTypes = new Vector.<TileType>();
      }
      
      public function get tileSet() : TileSet
      {
         return this._tileSet;
      }
      
      public function setSwapTypes(swaps:Vector.<TileType>) : void
      {
         this.swapTypes = swaps;
      }
      
      public function hasSwapType(type:uint) : Boolean
      {
         var i:int = 0;
         for(i = this.swapTypes.length - 1; i >= 0; )
         {
            if(this.swapTypes[i].type == type)
            {
               return true;
            }
            i--;
         }
         return false;
      }
      
      public function addSwapType(type:TileType) : void
      {
         this.swapTypes.push(type);
      }
      
      public function addSwapTypes(swaps:Vector.<TileType>) : void
      {
         var tileType:TileType = null;
         var type:uint = 0;
         var i:int = 0;
         var j:int = 0;
         for(i = swaps.length - 1; i >= 0; )
         {
            tileType = swaps[i];
            type = tileType.type;
            for(j = this.swapTypes.length - 1; j >= 0; )
            {
               if(this.swapTypes[j].type == type)
               {
                  type = 0;
                  break;
               }
               j--;
            }
            if(type != 0)
            {
               this.swapTypes.push(tileType);
            }
            i--;
         }
      }
      
      public function removeTilesFromSet() : void
      {
         var tileType:TileType = null;
         var i:int = 0;
         var j:int = 0;
         var tileTypes:Vector.<TileType> = this._tileSet.tileTypes;
         var tileDict:Dictionary = this._tileSet.typesByCode;
         for(i = this.swapTypes.length - 1; i >= 0; )
         {
            tileType = this.swapTypes[i];
            for(j = tileTypes.length - 1; j >= 0; )
            {
               if(tileTypes[j] == tileType)
               {
                  delete tileDict[tileType.type];
                  tileTypes.splice(j,1);
                  break;
               }
               j--;
            }
            i--;
         }
      }
      
      public function addTilesToSet(replaced:Vector.<TypeSelector>) : void
      {
         var tileType:TileType = null;
         var oldType:TileType = null;
         var i:int = 0;
         for(i = this.swapTypes.length - 1; i >= 0; )
         {
            tileType = this.swapTypes[i];
            if(this._tileSet.typesByCode[tileType.type] != null)
            {
               oldType = this._tileSet.replaceTileType(tileType);
               replaced.push(new TypeSelector(oldType,this.tileSet));
            }
            else
            {
               this._tileSet.addTileType(this.swapTypes[i]);
            }
            i--;
         }
      }
   }
}

