package game.data.ui
{
   import game.data.display.SpatialData;
   
   public class GestureState
   {
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "down";
      
      public var spatialData:SpatialData;
      
      public var state:String;
      
      public function GestureState(param1:String = "up", param2:SpatialData = null)
      {
         super();
         this.state = param1;
         if(param2 == null)
         {
            param2 = new SpatialData();
         }
         this.spatialData = param2;
      }
   }
}

