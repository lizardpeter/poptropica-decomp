package game.scenes.lands.shared.tileLib.tileSets
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.tileLib.LandTile;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class TileSet
   {
      
      public var name:String;
      
      protected var _loadedCount:Boolean;
      
      public var setType:String;
      
      protected var _tileTypes:Vector.<TileType>;
      
      public var typesByCode:Dictionary;
      
      public var tileSize:int = 64;
      
      public var allowMixedTiles:Boolean = false;
      
      public function TileSet()
      {
         super();
      }
      
      public function get loaded() : Boolean
      {
         return this._loadedCount == this.tileTypes.length;
      }
      
      public function getTypeByCode(typeCode:uint) : TileType
      {
         return this.typesByCode[typeCode];
      }
      
      public function getTileTypes(tileCode:uint) : Array
      {
         var a:Array = null;
         var codeBit:uint = 0;
         if(this.allowMixedTiles == true)
         {
            a = [];
            codeBit = 1;
            while(tileCode > 0)
            {
               if(codeBit & tileCode)
               {
                  a.push(this.typesByCode[codeBit]);
                  tileCode ^= codeBit;
               }
               codeBit += codeBit;
            }
            return a;
         }
         return [this.typesByCode[tileCode]];
      }
      
      final public function getType(tile:LandTile) : TileType
      {
         var codeBit:* = 0;
         var tileCode:uint = tile.type;
         if(this.allowMixedTiles == true)
         {
            codeBit = 2147483648;
            while(codeBit > 0)
            {
               if(codeBit & tileCode)
               {
                  return this.typesByCode[codeBit];
               }
               codeBit /= 2;
            }
            return null;
         }
         return this.typesByCode[tileCode];
      }
      
      public function get tileTypes() : Vector.<TileType>
      {
         return this._tileTypes;
      }
      
      public function set tileTypes(v:Vector.<TileType>) : void
      {
         var i:int = 0;
         this.typesByCode = new Dictionary();
         for(i = v.length - 1; i >= 0; )
         {
            this.typesByCode[v[i].type] = v[i];
            i--;
         }
         this._tileTypes = v;
      }
      
      public function addTileType(type:TileType) : void
      {
         var nextType:TileType = null;
         var i:int = 0;
         this.typesByCode[type.type] = type;
         var insertIndex:int = int(this.tileTypes.length);
         this.tileTypes.length = insertIndex;
         for(i = insertIndex - 1; i >= 0; )
         {
            nextType = this.tileTypes[i];
            if(nextType.drawOrder > type.drawOrder)
            {
               break;
            }
            this.tileTypes[insertIndex] = nextType;
            insertIndex--;
            i--;
         }
         this.tileTypes[insertIndex] = type;
      }
      
      public function replaceTileType(newType:TileType) : TileType
      {
         var oldType:TileType = null;
         var i:int = 0;
         this.typesByCode[newType.type] = newType;
         var typeCode:uint = newType.type;
         for(i = this.tileTypes.length - 1; i >= 0; )
         {
            if(this.tileTypes[i].type == typeCode)
            {
               oldType = this.tileTypes[i];
               this.tileTypes[i] = newType;
               return oldType;
            }
            i--;
         }
         return null;
      }
      
      public function destroy() : void
      {
         var i:int = 0;
         if(this._tileTypes == null)
         {
            return;
         }
         for(i = this._tileTypes.length - 1; i >= 0; )
         {
            this._tileTypes[i].destroy();
            i--;
         }
         this._tileTypes = null;
         this.typesByCode = null;
      }
   }
}

