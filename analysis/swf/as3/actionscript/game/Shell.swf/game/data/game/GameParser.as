package game.data.game
{
   import game.util.DataUtils;
   
   public class GameParser
   {
      
      public function GameParser()
      {
         super();
      }
      
      public function parse(param1:XML) : GameData
      {
         var _loc2_:GameData = new GameData();
         _loc2_.islands = DataUtils.getArray(param1.islands);
         _loc2_.firstScene = DataUtils.getString(param1.firstScene);
         _loc2_.defaultScene = DataUtils.getString(param1.defaultScene);
         _loc2_.overrideScene = DataUtils.getString(param1.overrideScene);
         _loc2_.autoLoadFirstScene = DataUtils.getBoolean(param1.autoLoadFirstScene);
         return _loc2_;
      }
   }
}

