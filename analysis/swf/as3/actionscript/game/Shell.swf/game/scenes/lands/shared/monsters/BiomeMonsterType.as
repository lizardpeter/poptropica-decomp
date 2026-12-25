package game.scenes.lands.shared.monsters
{
   import flash.utils.Dictionary;
   
   public class BiomeMonsterType
   {
      
      private var partIndices:Dictionary;
      
      public function BiomeMonsterType()
      {
         super();
         this.partIndices = new Dictionary();
      }
      
      public function getRandomPartIndex(part:String) : int
      {
         var list:Array = this.partIndices[part];
         if(list == null || list.length == 0)
         {
            return -1;
         }
         return list[int(Math.random() * list.length)];
      }
      
      public function setPartArray(part:String, indexArray:Array) : void
      {
         this.partIndices[part] = indexArray;
      }
      
      public function getPartArray(part:String) : Array
      {
         return this.partIndices[part];
      }
   }
}

