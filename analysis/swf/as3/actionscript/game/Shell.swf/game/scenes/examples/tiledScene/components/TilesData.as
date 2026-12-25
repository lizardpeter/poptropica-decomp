package game.scenes.examples.tiledScene.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class TilesData extends Component
   {
      
      public var tileData2D:Array = [[0,0,1,1,1,0,0,0],[0,0,1,1,1,1,1,0],[1,1,1,1,1,1,1,0],[1,1,1,1,1,1,1,1]];
      
      public var cellWidth:Number = 100;
      
      public var cellHeight:Number = 100;
      
      public var tileData:Vector.<Vector.<Vector.<int>>>;
      
      public var topUp:Boolean;
      
      public var zeroPoint:Point;
      
      public var refresh:Boolean = false;
      
      public function TilesData()
      {
         super();
      }
      
      public function randomizeBuilding() : void
      {
         var c:int = 0;
         var rand:int = 0;
         var d:int = 0;
         for(c = 0; c < tileData2D[0].length; )
         {
            rand = Math.round(Math.random() * 3);
            for(d = 1; d <= 3; )
            {
               if(d - 1 >= rand)
               {
                  tileData2D[d][c] = 1;
               }
               else
               {
                  tileData2D[d][c] = 0;
               }
               d++;
            }
            c++;
         }
         refresh = true;
      }
   }
}

