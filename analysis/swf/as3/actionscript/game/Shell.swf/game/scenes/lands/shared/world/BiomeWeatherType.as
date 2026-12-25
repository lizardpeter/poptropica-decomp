package game.scenes.lands.shared.world
{
   public class BiomeWeatherType
   {
      
      public var type:String;
      
      public var rate:Number;
      
      public function BiomeWeatherType(type:String, rarity:int = 300)
      {
         super();
         this.type = type;
         this.rate = 1 / rarity;
      }
   }
}

