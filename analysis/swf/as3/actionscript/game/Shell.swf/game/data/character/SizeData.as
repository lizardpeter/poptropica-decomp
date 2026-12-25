package game.data.character
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class SizeData
   {
      
      public var scale:Number;
      
      public var defaultEdgeData:EdgeData;
      
      public var dialogPositionPercent:Point;
      
      public var edgeDatas:Dictionary;
      
      public function SizeData(param1:Number = NaN, param2:EdgeData = null, param3:Number = NaN, param4:Number = NaN)
      {
         super();
         this.scale = param1;
         edgeDatas = new Dictionary();
         addEdgeData(param2);
         dialogPositionPercent = new Point();
         if(!isNaN(param3))
         {
            dialogPositionPercent.x = param3;
         }
         if(!isNaN(param4))
         {
            dialogPositionPercent.y = param4;
         }
      }
      
      public function addEdgeData(param1:EdgeData) : void
      {
         if(param1)
         {
            edgeDatas[param1.id] = param1;
            if(param1.id == "default")
            {
               defaultEdgeData = param1;
            }
         }
      }
      
      public function getEdgeData(param1:EdgeData) : EdgeData
      {
         return edgeDatas[param1];
      }
   }
}

