package game.scenes.lands.shared.tileLib.classes
{
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.TypeSelector;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   
   public class BiomeTileSwapper
   {
      
      private var biomeSwaps:Dictionary;
      
      private var lastBiome:String;
      
      private var replaced:Vector.<TypeSelector>;
      
      public function BiomeTileSwapper()
      {
         super();
         this.biomeSwaps = new Dictionary();
         this.replaced = new Vector.<TypeSelector>();
      }
      
      public function createSetSwap(biomeName:String, tileSet:TileSet) : TileSetSwapList
      {
         var swapList:Vector.<TileSetSwapList> = this.biomeSwaps[biomeName] as Vector.<TileSetSwapList>;
         if(swapList == null)
         {
            swapList = new Vector.<TileSetSwapList>();
            this.biomeSwaps[biomeName] = swapList;
         }
         var tileSetSwap:TileSetSwapList = new TileSetSwapList(tileSet);
         swapList.push(tileSetSwap);
         return tileSetSwap;
      }
      
      public function getSwapSet(biomeName:String, tileSet:TileSet) : TileSetSwapList
      {
         var swapSet:TileSetSwapList = null;
         var i:int = 0;
         var swapList:Vector.<TileSetSwapList> = this.biomeSwaps[biomeName] as Vector.<TileSetSwapList>;
         var setName:String = tileSet.name;
         if(swapList == null)
         {
            swapList = new Vector.<TileSetSwapList>();
            this.biomeSwaps[biomeName] = swapList;
         }
         for(i = swapList.length - 1; i >= 0; )
         {
            if(swapList[i].tileSet.name == setName)
            {
               return swapList[i];
            }
            i--;
         }
         swapSet = new TileSetSwapList(tileSet);
         swapList.push(swapSet);
         return swapSet;
      }
      
      public function addBiomeTiles(newBiome:String) : void
      {
         var i:int = 0;
         var swapList:Vector.<TileSetSwapList> = this.biomeSwaps[newBiome] as Vector.<TileSetSwapList>;
         if(swapList != null)
         {
            for(i = swapList.length - 1; i >= 0; )
            {
               swapList[i].addTilesToSet(this.replaced);
               i--;
            }
         }
         lastBiome = newBiome;
      }
      
      public function swapTiles(newBiome:String) : void
      {
         var swapList:Vector.<TileSetSwapList> = undefined;
         var i:int = 0;
         if(this.replaced)
         {
            this.restoreReplaced();
         }
         if(this.lastBiome != null)
         {
            swapList = this.biomeSwaps[lastBiome] as Vector.<TileSetSwapList>;
            if(swapList != null)
            {
               for(i = swapList.length - 1; i >= 0; )
               {
                  swapList[i].removeTilesFromSet();
                  i--;
               }
            }
         }
         swapList = this.biomeSwaps[newBiome] as Vector.<TileSetSwapList>;
         if(swapList != null)
         {
            for(i = swapList.length - 1; i >= 0; )
            {
               swapList[i].addTilesToSet(this.replaced);
               i--;
            }
         }
         lastBiome = newBiome;
      }
      
      private function restoreReplaced() : void
      {
         var sel:TypeSelector = null;
         var i:int = 0;
         for(i = this.replaced.length - 1; i >= 0; )
         {
            sel = this.replaced[i];
            sel.tileSet.replaceTileType(sel.tileType);
            i--;
         }
         this.replaced.length = 0;
      }
   }
}

