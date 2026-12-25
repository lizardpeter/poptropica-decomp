package game.scenes.gameJam.dancingZombie.components
{
   import ash.core.Component;
   import flash.geom.Point;
   import game.util.DataUtils;
   
   public class DanceAttack extends Component
   {
      
      public var patternId:String = "";
      
      public var patternPoints:Vector.<Point> = new Vector.<Point>();
      
      public var patternIndex:int = 0;
      
      public var lightColor:uint = 1044480;
      
      private var data:XML;
      
      public function DanceAttack(patternId:String, data:XML)
      {
         super();
         this.patternId = patternId;
         this.data = data;
         parsePattern();
      }
      
      private function parsePattern() : void
      {
         var points:XMLList = null;
         var pt:Point = null;
         var patterns:XMLList = data.pattern;
         for each(var pattern:XML in patterns)
         {
            if(pattern.attribute("id") == patternId)
            {
               points = pattern.point;
               break;
            }
         }
         for each(var point:XML in points)
         {
            pt = DataUtils.getPoint(point);
            patternPoints.push(pt);
            trace("POINT:" + pt);
         }
         this.lightColor = DataUtils.getUint(pattern.color);
      }
      
      override public function destroy() : void
      {
         patternPoints.splice(0,patternPoints.length);
         patternPoints = null;
         data = null;
         super.destroy();
      }
   }
}

