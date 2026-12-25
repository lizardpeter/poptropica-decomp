package game.scenes.mocktropica.mockLoadingScreen.systems
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.scenes.mocktropica.mockLoadingScreen.components.PixelCollapseComponent;
   import game.scenes.mocktropica.mockLoadingScreen.nodes.PixelCollapseNode;
   import game.systems.GameSystem;
   
   public class PixelCollapseSystem extends GameSystem
   {
      
      public function PixelCollapseSystem()
      {
         super(PixelCollapseNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(node:PixelCollapseNode, time:Number) : void
      {
         var n:uint = 0;
         var i:uint = 0;
         var curPixel:MovieClip = null;
         var clip:Sprite = node.display.displayObject as Sprite;
         var pc:PixelCollapseComponent = node.pixelCollapseComponent;
         for(n = 0; n < 5; )
         {
            addPixel(node,clip);
            n++;
         }
         for(i = 0; i < pc.pixels.length; )
         {
            curPixel = pc.pixels[i];
            curPixel.vy = curPixel.vy + pc.gravity;
            curPixel.x += curPixel.vx;
            curPixel.y += curPixel.vy;
            if(curPixel.y > pc.gameHeight)
            {
               pc.pixels.splice(i,1);
               clip.removeChild(curPixel);
            }
            i++;
         }
      }
      
      private function addPixel(node:PixelCollapseNode, clip:Sprite) : void
      {
         var pc:PixelCollapseComponent = node.pixelCollapseComponent;
         if(pc.points.length <= 0)
         {
            return;
         }
         var index:uint = Math.floor(Math.random() * pc.points.length);
         var px:Number = pc.pixelSize * pc.points[index].x;
         var py:Number = pc.pixelSize * pc.points[index].y;
         pc.points.splice(index,1);
         var hole:Sprite = new Sprite();
         hole.x = px;
         hole.y = py;
         hole.graphics.beginFill(0,1);
         hole.graphics.drawRect(0,0,pc.pixelSize,pc.pixelSize);
         hole.graphics.endFill();
         clip.addChild(hole);
         var pixel:MovieClip = new MovieClip();
         pixel.x = px;
         pixel.y = py;
         pixel.vx = Math.random() * 6 - 3;
         pixel.vy = -Math.random() * 3;
         pixel.graphics.lineStyle(1,0);
         pixel.graphics.beginFill(2660863,1);
         pixel.graphics.drawRect(0,0,pc.pixelSize,pc.pixelSize);
         pixel.graphics.endFill();
         pc.pixels.push(pixel);
         clip.addChild(pixel);
      }
   }
}

