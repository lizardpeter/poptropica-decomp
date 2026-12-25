package game.scenes.lands.shared.tileLib.painters
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.tileLib.classes.DetailType;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   
   public class LandDetailer
   {
      
      private var topClip:MovieClip;
      
      private var sideClip:MovieClip;
      
      private var bottomClip:MovieClip;
      
      private var topDetail:DetailType;
      
      private var sideDetail:DetailType;
      
      private var bottomDetail:DetailType;
      
      private var randMap:RandomMap;
      
      private var drawQueue:Vector.<LandDetail>;
      
      private var matrix:Matrix;
      
      private var context:RenderContext;
      
      public var sortDetails:Boolean = true;
      
      public function LandDetailer(randMap:RandomMap, groundObjects:MovieClip = null, ceilingObjects:MovieClip = null)
      {
         super();
         this.matrix = new Matrix();
         if(groundObjects)
         {
            this.topClip = groundObjects;
            groundObjects.stop();
         }
         if(ceilingObjects)
         {
            this.bottomClip = ceilingObjects;
            ceilingObjects.stop();
         }
         this.randMap = randMap;
         this.drawQueue = new Vector.<LandDetail>();
      }
      
      public function hasDetails() : Boolean
      {
         return this.drawQueue.length > 0;
      }
      
      public function setDetailClips(detailTypes:Dictionary) : void
      {
         var detail:DetailType = null;
         if(detailTypes != null)
         {
            detail = detailTypes[1];
            if(detail)
            {
               this.topClip = detail.clip;
               this.topDetail = detail;
            }
            else
            {
               this.topClip = null;
            }
            detail = detailTypes[4];
            if(detail)
            {
               this.bottomClip = detail.clip;
               this.bottomDetail = detail;
            }
            else
            {
               this.bottomClip = null;
            }
            detail = detailTypes[8];
            if(detail)
            {
               this.sideClip = detail.clip;
               this.sideDetail = detail;
            }
            else
            {
               this.sideClip = null;
            }
         }
         else
         {
            this.topClip = this.bottomClip = this.sideClip = null;
         }
      }
      
      public function makeTopDetails(startPt:Point, ctrlPt:Point, endPt:Point) : void
      {
         var t:Number = NaN;
         var angle:Number = NaN;
         if(!this.topClip)
         {
            return;
         }
         var x:Number = ctrlPt.x;
         var y:Number = ctrlPt.y;
         var count:int = Math.round(this.topDetail.minDetails + (this.topDetail.maxDetails - this.topDetail.minDetails) * ((this.randMap.getIntAt(3 * x,5 * y) & 0xFF) / 256));
         if(count <= 0)
         {
            return;
         }
         for(var rate:Number = 1 / count; --count >= 0; )
         {
            t = rate * (count + this.randMap.getNumberAt(2 * x,7 * y));
            x = t * (t * endPt.x) + (1 - t) * (2 * t * ctrlPt.x + (1 - t) * startPt.x);
            y = t * (t * endPt.y) + (1 - t) * (2 * t * ctrlPt.y + (1 - t) * startPt.y);
            angle = Math.atan2(t * (endPt.y - ctrlPt.y) + (1 - t) * (ctrlPt.y - startPt.y),t * (endPt.x - ctrlPt.x) + (1 - t) * (ctrlPt.x - startPt.x));
            this.drawQueue.push(new LandDetail(this.topClip,x,y,angle,this.topClip.totalFrames * this.randMap.getNumberAt(5 * x,3 * y) + 1,y));
         }
      }
      
      public function makeBottomDetails(startPt:Point, ctrlPt:Point, endPt:Point) : void
      {
         var t:Number = NaN;
         var angle:Number = NaN;
         if(!this.bottomClip)
         {
            return;
         }
         var x:Number = ctrlPt.x;
         var y:Number = ctrlPt.y;
         var count:int = Math.round(this.topDetail.minDetails + (this.topDetail.maxDetails - this.topDetail.minDetails) * ((this.randMap.getIntAt(3 * y,3 * x) & 0xFF) / 256));
         if(count <= 0)
         {
            return;
         }
         for(var rate:Number = 1 / count; --count >= 0; )
         {
            t = rate * (count + this.randMap.getNumberAt(10 * x,10 * y));
            x = t * (t * endPt.x) + (1 - t) * (2 * t * ctrlPt.x + (1 - t) * startPt.x);
            y = t * (t * endPt.y) + (1 - t) * (2 * t * ctrlPt.y + (1 - t) * startPt.y);
            angle = Math.atan2(t * (endPt.y - ctrlPt.y) + (1 - t) * (ctrlPt.y - startPt.y),t * (endPt.x - ctrlPt.x) + (1 - t) * (ctrlPt.x - startPt.x));
            this.drawQueue.push(new LandDetail(this.bottomClip,x,y,angle,this.bottomClip.totalFrames * this.randMap.getNumberAt(5 * x,5 * y) + 1,-y));
         }
      }
      
      public function makeSideDetails(startPt:Point, ctrlPt:Point, endPt:Point) : void
      {
         var t:Number = NaN;
         var angle:Number = NaN;
         if(!this.sideClip)
         {
            return;
         }
         var x:Number = ctrlPt.x;
         var y:Number = ctrlPt.y;
         var count:int = Math.round(this.topDetail.minDetails + (this.topDetail.maxDetails - this.topDetail.minDetails) * ((this.randMap.getIntAt(3 * y,3 * x) & 0xFF) / 256));
         if(count <= 0)
         {
            return;
         }
         for(var rate:Number = 1 / count; --count >= 0; )
         {
            t = rate * (count + this.randMap.getNumberAt(10 * x,10 * y));
            x = t * (t * endPt.x) + (1 - t) * (2 * t * ctrlPt.x + (1 - t) * startPt.x);
            y = t * (t * endPt.y) + (1 - t) * (2 * t * ctrlPt.y + (1 - t) * startPt.y);
            angle = Math.atan2(t * (endPt.y - ctrlPt.y) + (1 - t) * (ctrlPt.y - startPt.y),t * (endPt.x - ctrlPt.x) + (1 - t) * (ctrlPt.x - startPt.x));
            this.drawQueue.push(new LandDetail(this.sideClip,x,y,angle,this.sideClip.totalFrames * this.randMap.getNumberAt(5 * x,5 * y) + 1,-y));
         }
      }
      
      public function drawDetails(dest:BitmapData, offsetMatrix:Matrix, bounds:Rectangle) : void
      {
         var detail:LandDetail = null;
         var i:int = 0;
         if(this.sortDetails)
         {
            this.sortQueue();
         }
         for(i = this.drawQueue.length - 1; i >= 0; )
         {
            detail = this.drawQueue[i];
            this.matrix.setTo(1,0,0,1,0,0);
            this.matrix.rotate(detail.angle);
            this.matrix.tx = offsetMatrix.tx + detail.x;
            this.matrix.ty = offsetMatrix.ty + detail.y;
            detail.detail.gotoAndStop(detail.detailFrame);
            dest.draw(detail.detail,this.matrix,null,null,bounds);
            i--;
         }
         this.drawQueue.length = 0;
      }
      
      private function sortQueue() : void
      {
         var d:LandDetail = null;
         var temp:* = null;
         var j:int = 0;
         var insert:int = 0;
         var i:int = 0;
         var len:int = int(this.drawQueue.length);
         for(i = 1; i < len; )
         {
            d = this.drawQueue[i];
            j = i - 1;
            while(j >= 0)
            {
               if(this.drawQueue[j].drawOrder >= d.drawOrder)
               {
                  break;
               }
               this.drawQueue[j + 1] = this.drawQueue[j];
               j--;
            }
            this.drawQueue[j + 1] = d;
            i++;
         }
      }
      
      public function set renderContext(rc:RenderContext) : void
      {
         this.context = rc;
      }
   }
}

