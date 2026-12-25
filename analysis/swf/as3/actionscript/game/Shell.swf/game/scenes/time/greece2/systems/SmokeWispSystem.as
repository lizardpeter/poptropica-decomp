package game.scenes.time.greece2.systems
{
   import ash.core.Engine;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.scenes.time.greece2.components.SmokeWisp;
   import game.scenes.time.greece2.components.smokePoint;
   import game.scenes.time.greece2.nodes.SmokeWispNode;
   import game.systems.GameSystem;
   
   public class SmokeWispSystem extends GameSystem
   {
      
      public var lineAlpha:Number = 0.2;
      
      private var pointCount:Number = 0;
      
      private var wait:Number = 0;
      
      private var lineColor:uint = 13355416;
      
      public function SmokeWispSystem()
      {
         super(SmokeWispNode,updateNode,addNode);
      }
      
      override public function addToEngine(engine:Engine) : void
      {
         super.addToEngine(engine);
      }
      
      private function addNode(node:SmokeWispNode) : void
      {
         var smokeWisp:SmokeWisp = node.smokeWisp;
         addWispPoint(smokeWisp);
      }
      
      private function updateNode(node:SmokeWispNode, time:Number) : void
      {
         var smokeWisp:SmokeWisp = node.smokeWisp;
         addWispPoint(smokeWisp);
         moveWispPoints(smokeWisp);
         drawline(smokeWisp);
      }
      
      public function addWispPoint(smokeWisp:SmokeWisp) : void
      {
         var pt:smokePoint = null;
         wait++;
         if(wait > 5)
         {
            wait = 0;
            pt = new smokePoint(0,0,Math.random() * 1 - 0.5,-2);
            smokeWisp.drawPoints.unshift(pt);
            pointCount = smokeWisp.drawPoints.length;
         }
      }
      
      public function moveWispPoints(smokeWisp:SmokeWisp) : void
      {
         var i:int = 0;
         var point:smokePoint = null;
         for(i = 0; i < smokeWisp.drawPoints.length; )
         {
            point = smokeWisp.drawPoints[i];
            point.x += point.velX;
            point.y += point.velY;
            point.velX += point.velX * 0.001;
            point.velY += point.velY * 0.002;
            if(point.y < -1000)
            {
               smokeWisp.drawPoints.splice(i,1);
            }
            smokeWisp.drawPoints[i] = point;
            i++;
         }
      }
      
      public function drawline(smokeWisp:SmokeWisp) : void
      {
         var i:int = 0;
         var currPt:smokePoint = null;
         var nextPt:Point = null;
         var midX:Number = NaN;
         var midY:Number = NaN;
         var lineClip:MovieClip = smokeWisp.lineMc;
         var shiftRange:Number = smokeWisp.shiftRange;
         lineClip.graphics.clear();
         lineAlpha = 0.25;
         lineClip.graphics.lineStyle(2,lineColor,lineAlpha,false);
         lineClip.graphics.moveTo(0,0);
         for(i = 0; i < smokeWisp.drawPoints.length; )
         {
            currPt = smokeWisp.drawPoints[i];
            if(i + 1 < smokeWisp.drawPoints.length)
            {
               nextPt = smokeWisp.drawPoints[i + 1];
               if(nextPt != null)
               {
                  midX = (nextPt.x + currPt.x) / 2;
                  midY = (nextPt.y + currPt.y) / 2;
                  lineClip.graphics.curveTo(currPt.x,currPt.y,midX,midY);
               }
            }
            lineAlpha -= lineAlpha * 0.04;
            lineClip.graphics.lineStyle(2,lineColor,lineAlpha,false,"normal","none");
            i++;
         }
      }
   }
}

