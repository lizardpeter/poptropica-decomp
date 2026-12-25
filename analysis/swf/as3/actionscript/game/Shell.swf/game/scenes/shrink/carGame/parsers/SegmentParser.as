package game.scenes.shrink.carGame.parsers
{
   import game.scenes.shrink.carGame.hitData.ObstacleData;
   import game.scenes.shrink.carGame.hitData.SegmentData;
   import game.util.DataUtils;
   
   public class SegmentParser
   {
      
      public function SegmentParser()
      {
         super();
      }
      
      public static function parse(segmentXML:XML) : SegmentData
      {
         var data:SegmentData = new SegmentData();
         var obstacles:XMLList = segmentXML.obstacles;
         data.backgroundClip = segmentXML.background;
         data.event = segmentXML.event;
         if(obstacles.length() > 0)
         {
            data.obstacles = parseObstacles(obstacles.children());
         }
         return data;
      }
      
      public static function parseObstacles(obstaclesXML:XMLList) : Vector.<ObstacleData>
      {
         var obstacleXML:XML = null;
         var obstacleData:ObstacleData = null;
         var number:uint = 0;
         var obstaclesVector:Vector.<ObstacleData> = new Vector.<ObstacleData>();
         for(number = 0; number < obstaclesXML.length(); )
         {
            obstacleData = new ObstacleData();
            obstacleXML = obstaclesXML[number][0];
            obstacleData.type = DataUtils.useString(obstacleXML.type,null);
            obstacleData.clipName = DataUtils.useString(obstacleXML.clip,null);
            obstacleData.x = DataUtils.useNumber(obstacleXML.x,NaN);
            obstacleData.y = DataUtils.useNumber(obstacleXML.y,NaN);
            obstaclesVector.push(obstacleData);
            number++;
         }
         return obstaclesVector;
      }
   }
}

