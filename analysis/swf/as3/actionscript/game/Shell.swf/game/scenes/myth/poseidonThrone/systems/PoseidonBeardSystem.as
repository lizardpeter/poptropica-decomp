package game.scenes.myth.poseidonThrone.systems
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.scenes.myth.poseidonThrone.components.PoseidonBeardComponent;
   import game.scenes.myth.poseidonThrone.nodes.PoseidonBeardNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class PoseidonBeardSystem extends GameSystem
   {
      
      public function PoseidonBeardSystem()
      {
         super(PoseidonBeardNode,updateNode,initBeard);
         super.fixedTimestep = 0.03333333333333333;
      }
      
      private function updateNode(node:PoseidonBeardNode, time:Number) : void
      {
         var mustachioNum:Number = NaN;
         var number:Number = NaN;
         var clip:MovieClip = null;
         var pClip:MovieClip = null;
         var point:Spatial = null;
         var target:Spatial = null;
         var entity:Entity = node.entity;
         var beard:PoseidonBeardComponent = node.beard;
         var display:Display = node.display;
         for(mustachioNum = 0; mustachioNum < 4; )
         {
            clip = MovieClip(EntityUtils.getDisplayObject(entity).getChildByName("mustachio" + mustachioNum));
            beard.timers[mustachioNum] += time;
            for(number = 1; number < 6; )
            {
               pClip = MovieClip(clip.getChildByName("p" + number));
               point = beard.mustachio[mustachioNum][number];
               target = beard.mustachio[mustachioNum][number - 1];
               point.rotation = 0.2 * Math.sin(beard.timers[mustachioNum]);
               point.x = target.x - beard.radius * Math.cos(target.rotation);
               point.y = target.y - beard.radius * Math.sin(target.rotation);
               point.rotation += target.rotation;
               pClip.x = point.x;
               pClip.y = point.y;
               pClip.rotation = point.rotation;
               number++;
            }
            mustachioNum++;
         }
         drawBeard(node);
      }
      
      private function initBeard(node:PoseidonBeardNode) : void
      {
         var timer:int = 0;
         var number:int = 0;
         var mustachioNum:int = 0;
         var clip:MovieClip = null;
         var point:MovieClip = null;
         var spatial:Spatial = null;
         var entity:Entity = node.entity;
         var beard:PoseidonBeardComponent = node.beard;
         for(mustachioNum = 0; mustachioNum < 4; )
         {
            timer = 0;
            if(mustachioNum == 0 || mustachioNum == 1)
            {
               timer = 2.0943951023931953;
            }
            beard.timers.push(timer);
            beard.mustachio.push(new Vector.<Spatial>());
            clip = MovieClip(EntityUtils.getDisplayObject(entity).getChildByName("mustachio" + mustachioNum));
            for(number = 0; number < 6; )
            {
               point = MovieClip(clip.getChildByName("p" + number));
               spatial = new Spatial(point.x,point.y);
               spatial.rotation = point.rotation;
               beard.mustachio[mustachioNum].push(spatial);
               number++;
            }
            mustachioNum++;
         }
      }
      
      private function drawBeard(node:PoseidonBeardNode) : void
      {
         var clip:MovieClip = null;
         var lineWidth:Number = NaN;
         var deltaX:Number = NaN;
         var deltaY:Number = NaN;
         var number:Number = NaN;
         var mustachioNum:Number = NaN;
         var display:Display = node.display;
         var beard:PoseidonBeardComponent = node.beard;
         var entity:Entity = node.entity;
         for(mustachioNum = 0; mustachioNum < 4; )
         {
            clip = MovieClip(EntityUtils.getDisplayObject(entity).getChildByName("mustachio" + mustachioNum));
            clip.graphics.clear();
            lineWidth = beard.thickness;
            clip.graphics.lineStyle(lineWidth,0);
            clip.graphics.moveTo(beard.mustachio[mustachioNum][0].x,beard.mustachio[mustachioNum][0].y);
            for(number = 0; number < 5; )
            {
               lineWidth -= 1.5;
               clip.graphics.lineStyle(lineWidth,2189176);
               deltaX = (beard.mustachio[mustachioNum][number].x + beard.mustachio[mustachioNum][number + 1].x) / 2;
               deltaY = (beard.mustachio[mustachioNum][number].y + beard.mustachio[mustachioNum][number + 1].y) / 2;
               clip.graphics.curveTo(beard.mustachio[mustachioNum][number].x,beard.mustachio[mustachioNum][number].y,deltaX,deltaY);
               number++;
            }
            mustachioNum++;
         }
      }
   }
}

