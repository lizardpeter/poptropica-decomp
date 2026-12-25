package game.scenes.lands.shared.world
{
   public class RealmBiomeData
   {
      
      public var weatherTypes:Vector.<BiomeWeatherType>;
      
      public var topSkyColors:Array;
      
      public var bottomSkyColors:Array;
      
      public var gravity:Number;
      
      public function RealmBiomeData()
      {
         super();
         this.weatherTypes = new Vector.<BiomeWeatherType>();
      }
   }
}

