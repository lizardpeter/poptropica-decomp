package game.scenes.mocktropica.mockLoadingScreen.components
{
   import ash.core.Component;
   import engine.components.Display;
   import flash.geom.Point;
   
   public class PixelCollapseComponent extends Component
   {
      
      public var pixelSize:uint;
      
      public var gameWidth:uint;
      
      public var gameHeight:uint;
      
      public var pixels:Array = [];
      
      public var gravity:Number = 1;
      
      public var points:Array = [];
      
      public var display:Display;
      
      public function PixelCollapseComponent(display:Display, sceneWidth:uint, sceneHeight:uint, pixelSize:uint = 20)
      {
         var i:uint = 0;
         super();
         this.display = display;
         this.pixelSize = pixelSize;
         gameWidth = sceneWidth;
         gameHeight = sceneHeight;
         var cols:uint = Math.ceil(gameWidth / pixelSize);
         var rows:uint = Math.ceil(gameHeight / pixelSize);
         var col:* = 0;
         var row:uint = 0;
         for(i = 0; i < cols * rows; )
         {
            points.push(new Point(col,row));
            var _temp_5:* = uint(Number(col) + 1);
            col++;
            if(_temp_5 >= cols)
            {
               row++;
               col = 0;
            }
            i++;
         }
      }
   }
}

