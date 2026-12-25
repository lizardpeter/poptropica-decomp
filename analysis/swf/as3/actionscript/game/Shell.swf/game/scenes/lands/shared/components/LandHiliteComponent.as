package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class LandHiliteComponent extends Component
   {
      
      public const RED_HILITE:int = 15597568;
      
      public const WHITE_HILITE:int = 16777215;
      
      public var tileGrid:Shape;
      
      public var hiliteBox:Shape;
      
      public var hiliteRect:Rectangle;
      
      public var hiliteColor:int;
      
      public var gridSize:int;
      
      public var autoUpdate:Boolean = true;
      
      public function LandHiliteComponent(_parent:DisplayObjectContainer, mapOffsetX:int)
      {
         super();
         this.hiliteRect = new Rectangle();
         this.createEditGrid(_parent,mapOffsetX);
      }
      
      public function setHiliteColor(newColor:int) : void
      {
         this.hiliteColor = newColor;
         this.redrawHilite();
      }
      
      public function hideHilite() : void
      {
         this.hiliteBox.visible = false;
      }
      
      public function showHilite() : void
      {
         this.hiliteBox.visible = true;
      }
      
      public function redrawGrid(tileSize:int, rows:int, cols:int) : void
      {
         var i:int = 0;
         if(this.gridSize == tileSize)
         {
            return;
         }
         this.gridSize = tileSize;
         var g:Graphics = this.tileGrid.graphics;
         g.clear();
         var maxX:Number = cols * tileSize;
         var maxY:Number = rows * tileSize;
         g.lineStyle(2,0,0.15);
         g.drawRect(0,0,maxX,maxY);
         for(i = cols - 1; i >= 1; )
         {
            g.moveTo(i * tileSize,0);
            g.lineTo(i * tileSize,maxY);
            i--;
         }
         for(i = rows - 1; i >= 1; )
         {
            g.moveTo(0,i * tileSize);
            g.lineTo(maxX,i * tileSize);
            i--;
         }
      }
      
      public function setRectPoints(p1:Point, p2:Point) : void
      {
         if(p1.x <= p2.x)
         {
            this.hiliteRect.x = p1.x;
            this.hiliteRect.right = p2.x;
         }
         else
         {
            this.hiliteRect.x = p2.x;
            this.hiliteRect.right = p1.x;
         }
         if(p1.y <= p2.y)
         {
            this.hiliteRect.y = p1.y;
            this.hiliteRect.bottom = p2.y;
         }
         else
         {
            this.hiliteRect.y = p2.y;
            this.hiliteRect.bottom = p1.y;
         }
      }
      
      public function setBrushSize(base_size:int) : void
      {
         if(this.hiliteRect.width == base_size && this.hiliteRect.height == base_size)
         {
            return;
         }
         this.hiliteRect.width = this.hiliteRect.height = base_size;
         this.redrawHilite();
      }
      
      public function redrawHilite() : void
      {
         var g:Graphics = this.hiliteBox.graphics;
         g.clear();
         g.lineStyle(2,this.hiliteColor);
         g.drawRect(0,0,this.hiliteRect.width,this.hiliteRect.height);
      }
      
      private function createEditGrid(_parent:DisplayObjectContainer, mapOffsetX:int) : void
      {
         this.tileGrid = new Shape();
         this.tileGrid.x = mapOffsetX;
         this.tileGrid.visible = false;
         _parent.addChild(this.tileGrid);
         this.hiliteBox = new Shape();
         _parent.addChild(this.hiliteBox);
         this.hiliteBox.visible = false;
      }
   }
}

