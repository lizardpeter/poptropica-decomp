package game.scenes.lands.shared.classes
{
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import game.scenes.lands.shared.tileLib.classes.RandomMap;
   
   public class SkyRenderer
   {
      
      private const minMountainPct:Number = 0.4;
      
      private const maxMountainPct:Number = 0.6;
      
      private var topSkyColors:Array = [1859731,2524596,3254997,2653598,2118250,1123639,658459,792878,1859731];
      
      private var botSkyColors:Array = [15524778,10411489,8641781,10732215,15501099,1987178,924460,1654870,15524778];
      
      private var starShape:Shape;
      
      private var bdBitmap:BitmapData;
      
      public function SkyRenderer(bitmap:BitmapData)
      {
         super();
         this.bdBitmap = bitmap;
         this.starShape = new Shape();
      }
      
      public function get topColors() : Array
      {
         return this.topSkyColors;
      }
      
      public function get botColors() : Array
      {
         return this.botSkyColors;
      }
      
      public function init(randMap:RandomMap) : void
      {
         this.drawFixedStars(this.starShape,randMap);
      }
      
      public function setSkyColors(newTops:Array, newBots:Array) : void
      {
         var i:int = 0;
         this.topSkyColors.length = newTops.length;
         this.botSkyColors.length = newBots.length;
         for(i = newTops.length - 1; i >= 0; )
         {
            this.topSkyColors[i] = uint(newTops[i]);
            i--;
         }
         for(i = newBots.length - 1; i >= 0; )
         {
            this.botSkyColors[i] = uint(newBots[i]);
            i--;
         }
      }
      
      public function redraw(clock:LandClock, terrainMap:RandomMap) : void
      {
         var s:Shape = new Shape();
         var dayPct:Number = clock.getDayPercent();
         var topColor:uint = this.getGradientValue(this.topSkyColors,dayPct);
         this.drawSky(s,dayPct,topColor);
         this.drawMountains(s,terrainMap,topColor,0.4,0.6,0);
         this.drawMountains(s,terrainMap,topColor,0.4 - 0.1,0.6 - 0.1,3);
      }
      
      private function drawMountains(s:Shape, terrainMap:RandomMap, topColor:uint, min:Number, max:Number, offset:uint) : void
      {
         var xcur:Number = NaN;
         var ycur:Number = NaN;
         var g:Graphics = s.graphics;
         g.clear();
         var xstep:Number = (20 + this.bdBitmap.width) / terrainMap.width;
         var h:Number = this.bdBitmap.height;
         var xprev:Number = -20;
         var yprev:Number = h * (1 - min - (max - min) * terrainMap.getNumberAt(0,37 + offset));
         var xmax:Number = this.bdBitmap.width + 20;
         var matrix:Matrix = new Matrix();
         matrix.createGradientBox(this.bdBitmap.width,h,3.141592653589793 / 2);
         g.beginGradientFill("linear",[topColor,0],[255,255],[max * 255,255],matrix);
         g.moveTo(xmax,h + 20);
         g.lineTo(-20,h + 20);
         var step:Number = 0;
         do
         {
            xcur = xprev + xstep;
            ycur = h * (1 - min - (max - min) * terrainMap.getNumberAt(step,37 + offset));
            g.curveTo(xprev,yprev,(xcur + xprev) / 2,(ycur + yprev) / 2);
            xprev = xcur;
            yprev = ycur;
            step += 1;
         }
         while(xcur < xmax);
         g.endFill();
         this.bdBitmap.draw(s);
      }
      
      private function drawSky(s:Shape, dayPct:Number, topColor:uint) : void
      {
         var g:Graphics = s.graphics;
         var matrix:Matrix = new Matrix();
         matrix.createGradientBox(this.bdBitmap.width,this.bdBitmap.width / 2,3.141592653589793 / 2);
         g.beginGradientFill("linear",[topColor,this.getGradientValue(this.botSkyColors,dayPct)],[255,255],[100,255],matrix);
         g.drawRect(0,0,this.bdBitmap.width,this.bdBitmap.height);
         this.bdBitmap.draw(s);
         g.clear();
         var alpha:Number = Math.abs(dayPct - 0.75);
         if(alpha > 0.25)
         {
            return;
         }
         alpha = 1 - alpha / 0.25;
         this.bdBitmap.draw(this.starShape,null,new ColorTransform(1,1,1,alpha));
      }
      
      private function drawFixedStars(s:Shape, randMap:RandomMap) : void
      {
         var i:int = 0;
         var g:Graphics = s.graphics;
         g.clear();
         for(i = 1; i <= 70; )
         {
            g.beginFill(16777215,randMap.getNumberAt(i * 3,i) * 0.75);
            g.drawCircle(randMap.getNumberAt(i * 5,i * 3) * this.bdBitmap.width,randMap.getNumberAt(i * 2,i * 5) * this.bdBitmap.width / 2,0.5 + 2 * randMap.getNumberAt(i * 7,i * 2));
            i++;
         }
      }
      
      private function getGradientValue(a:Array, pct:Number) : uint
      {
         var i:int = Math.floor(pct * (a.length - 1));
         var t:Number = pct * (a.length - 1) - i;
         var c1:uint = uint(a[i]);
         var c2:uint = uint(a[i + 1]);
         var r:int = (1 - t) * (c1 >> 16) + t * (c2 >> 16);
         var g:int = (1 - t) * (c1 >> 8 & 0xFF) + t * (c2 >> 8 & 0xFF);
         var b:int = (1 - t) * (c1 & 0xFF) + t * (c2 & 0xFF);
         return (r << 16) + (g << 8) + b;
      }
   }
}

