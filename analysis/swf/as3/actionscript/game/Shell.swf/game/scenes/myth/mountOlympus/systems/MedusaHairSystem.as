package game.scenes.myth.mountOlympus.systems
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.scenes.myth.mountOlympus.components.MedusaHairComponent;
   import game.scenes.myth.mountOlympus.nodes.MedusaHairNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   
   public class MedusaHairSystem extends GameSystem
   {
      
      public function MedusaHairSystem()
      {
         super(MedusaHairNode,updateNode,initHair);
         super.fixedTimestep = 0.03333333333333333;
      }
      
      private function updateNode(node:MedusaHairNode, time:Number) : void
      {
         var snakeNum:Number = NaN;
         var number:Number = NaN;
         var clip:MovieClip = null;
         var pClip:MovieClip = null;
         var point:Spatial = null;
         var target:Spatial = null;
         if(PlatformUtils.isMobileOS && node.hair.drawOnce)
         {
            if(node.hair.drawnOnce)
            {
               node.entity.remove(MedusaHairComponent);
               return;
            }
            node.hair.drawnOnce = true;
         }
         var hair:MedusaHairComponent = node.hair;
         var entity:Entity = node.entity;
         var display:Display = node.display;
         for(snakeNum = 0; snakeNum < hair.snake.length; )
         {
            clip = MovieClip(EntityUtils.getDisplayObject(entity).getChildByName("snake" + snakeNum));
            if(!clip)
            {
               clip = MovieClip(EntityUtils.getDisplayObject(entity));
            }
            var _loc12_:Number = snakeNum;
            var _loc13_:Number = hair.timers[_loc12_] + time;
            hair.timers[_loc12_] = _loc13_;
            if(hair.state[snakeNum] == "lick" || hair.state[snakeNum] == "return")
            {
               showTongue(node,snakeNum);
            }
            for(number = 1; number < 5; )
            {
               pClip = MovieClip(clip.getChildByName("p" + number));
               point = hair.snake[snakeNum][number];
               target = hair.snake[snakeNum][number - 1];
               point.rotation = Math.sin(hair.timers[snakeNum]);
               point.x = target.x - hair.radius * Math.cos(target.rotation);
               point.y = target.y - hair.radius * Math.sin(target.rotation);
               point.rotation += target.rotation;
               pClip.x = point.x;
               pClip.y = point.y;
               pClip.rotation = point.rotation;
               number++;
            }
            snakeNum++;
         }
         drawHair(node);
      }
      
      private function initHair(node:MedusaHairNode) : void
      {
         var entity:Entity = null;
         var hair:MedusaHairComponent = null;
         var timer:Number = NaN;
         var speed:Number = NaN;
         var number:int = 0;
         var snakeNum:int = 0;
         var clip:MovieClip = null;
         var point:MovieClip = null;
         var spatial:Spatial = null;
         if(node.id.id != "medusaSnake")
         {
            entity = node.entity;
            hair = node.hair;
            for(snakeNum = 0; snakeNum < 8; )
            {
               hair.radius = Math.random() * 10 + 15;
               speed = Math.random() * 0.025 + 0.02;
               timer = Math.random() * 3 * 3.141592653589793 - snakeNum;
               hair.timers.push(timer);
               hair.snake.push(new Vector.<Spatial>());
               hair.speeds.push(speed);
               clip = MovieClip(EntityUtils.getDisplayObject(entity).getChildByName("snake" + snakeNum));
               for(number = 0; number < 5; )
               {
                  point = MovieClip(clip.getChildByName("p" + number));
                  spatial = new Spatial(point.x,point.y);
                  spatial.rotation = point.rotation;
                  hair.snake[snakeNum].push(spatial);
                  if(number == 4)
                  {
                     point.visible = false;
                  }
                  number++;
               }
               hair.head.push(MovieClip(clip.getChildByName("head")));
               hair.state.push("idle");
               MovieClip(hair.head[snakeNum].getChildByName("tongue")).scaleX = 0;
               snakeNum++;
            }
         }
      }
      
      private function drawHair(node:MedusaHairNode) : void
      {
         var clip:MovieClip = null;
         var lineWidth:Number = NaN;
         var deltaX:Number = NaN;
         var deltaY:Number = NaN;
         var number:Number = NaN;
         var snakeNum:Number = NaN;
         var display:Display = node.display;
         var hair:MedusaHairComponent = node.hair;
         var entity:Entity = node.entity;
         for(snakeNum = 0; snakeNum < hair.snake.length; )
         {
            clip = MovieClip(EntityUtils.getDisplayObject(entity).getChildByName("snake" + snakeNum));
            if(!clip)
            {
               clip = MovieClip(EntityUtils.getDisplayObject(entity));
            }
            clip.graphics.clear();
            lineWidth = hair.thickness;
            clip.graphics.lineStyle(lineWidth,3951667);
            clip.graphics.moveTo(hair.snake[snakeNum][0].x,hair.snake[snakeNum][0].y);
            for(number = 0; number < 4; )
            {
               lineWidth -= 1;
               clip.graphics.lineStyle(lineWidth,3951667);
               deltaX = (hair.snake[snakeNum][number].x + hair.snake[snakeNum][number + 1].x) / 2;
               deltaY = (hair.snake[snakeNum][number].y + hair.snake[snakeNum][number + 1].y) / 2;
               clip.graphics.curveTo(hair.snake[snakeNum][number].x,hair.snake[snakeNum][number].y,deltaX,deltaY);
               number++;
            }
            lineWidth = hair.thickness - 5;
            clip.graphics.lineStyle(lineWidth,7968614);
            clip.graphics.moveTo(hair.snake[snakeNum][0].x,hair.snake[snakeNum][0].y);
            for(number = 0; number < 4; )
            {
               lineWidth -= 1;
               clip.graphics.lineStyle(lineWidth,7968614);
               deltaX = (hair.snake[snakeNum][number].x + hair.snake[snakeNum][number + 1].x) / 2;
               deltaY = (hair.snake[snakeNum][number].y + hair.snake[snakeNum][number + 1].y) / 2;
               clip.graphics.curveTo(hair.snake[snakeNum][number].x,hair.snake[snakeNum][number].y,deltaX,deltaY);
               number++;
            }
            hair.head[snakeNum].x = (hair.snake[snakeNum][3].x + hair.snake[snakeNum][4].x) / 2;
            hair.head[snakeNum].y = (hair.snake[snakeNum][3].y + hair.snake[snakeNum][4].y) / 2;
            hair.head[snakeNum].rotation = -clip.rotation;
            if(Math.random() * 30 < 1)
            {
               hair.state[snakeNum] = "lick";
            }
            snakeNum++;
         }
      }
      
      private function showTongue(node:MedusaHairNode, snakeNum:int) : void
      {
         var hair:MedusaHairComponent = node.hair;
         var clip:MovieClip = MovieClip(hair.head[snakeNum].getChildByName("tongue"));
         if(hair.state[snakeNum] == "lick")
         {
            clip.scaleX += (1 - clip.scaleX) / 4;
            if(clip.scaleX > 0.98)
            {
               hair.state[snakeNum] = "return";
            }
         }
         else
         {
            clip.scaleX -= clip.scaleX / 4;
            if(clip.scaleX < 0.02)
            {
               hair.state[snakeNum] = "idle";
            }
         }
      }
   }
}

