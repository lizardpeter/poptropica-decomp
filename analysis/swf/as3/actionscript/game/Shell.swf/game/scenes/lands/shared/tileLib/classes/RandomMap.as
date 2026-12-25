package game.scenes.lands.shared.tileLib.classes
{
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class RandomMap
   {
      
      private var _seed:uint;
      
      private var bitmapData:BitmapData;
      
      private var curPixel:uint;
      
      public function RandomMap(start_seed:uint, width:int, height:int)
      {
         super();
         this._seed = start_seed;
         this.bitmapData = new BitmapData(width,height,false,0);
         this.curPixel = 0;
      }
      
      public function makeNoise() : void
      {
         this.bitmapData.noise(this._seed);
      }
      
      public function makeOffsetPerlin(offset:Point, baseX:Number, baseY:Number, octaves:int = 6) : void
      {
         var i:int = 0;
         var offsets:Array = new Array(octaves);
         for(i = octaves - 1; i >= 0; )
         {
            offsets[i] = offset;
            i--;
         }
         this.bitmapData.perlinNoise(baseX,baseY,octaves,this._seed,false,false,7,false,offsets);
      }
      
      public function interpolatePerlin(baseX:Number, baseY:Number, leftOffset:Point, rightOffset:Point, octaves:int = 6) : void
      {
         var i:int = 0;
         var rightOffsets:Array = new Array(octaves);
         var leftOffsets:Array = new Array(octaves);
         for(i = octaves - 1; i >= 0; )
         {
            rightOffsets[i] = rightOffset;
            leftOffsets[i] = leftOffset;
            i--;
         }
         var width:int = this.bitmapData.width;
         var height:int = this.bitmapData.height;
         this.bitmapData.perlinNoise(baseX,baseY,octaves,this._seed,false,false,7,false,leftOffsets);
         var rightPerlin:BitmapData = new BitmapData(width,height,true,0);
         rightPerlin.perlinNoise(baseX,baseY,octaves,this._seed,false,false,7,false,rightOffsets);
         var gradient:Shape = new Shape();
         var matrix:Matrix = new Matrix();
         matrix.createGradientBox(width,height);
         gradient.graphics.beginGradientFill("linear",[16777215,16777215],[0,1],[0,128],matrix);
         gradient.graphics.drawRect(0,0,width,height);
         gradient.graphics.endFill();
         rightPerlin.draw(gradient,null,null,"alpha");
         this.bitmapData.draw(rightPerlin);
         rightPerlin.dispose();
      }
      
      public function blendMap(otherMap:RandomMap) : void
      {
         this.bitmapData.draw(otherMap.getBitmapData(),null,null,"difference");
      }
      
      public function blendPerlin() : void
      {
         var bm:BitmapData = new BitmapData(this.bitmapData.width,this.bitmapData.height,false,0);
         bm.perlinNoise(this.bitmapData.width * 1.2,this.bitmapData.height * 1.2,5,this.seed + 1,true,true);
         this.bitmapData.draw(bm,null,null,"difference");
      }
      
      public function reset() : void
      {
         this.curPixel = 0;
      }
      
      public function getRandom() : Number
      {
         if(++curPixel >= this.bitmapData.width * this.bitmapData.height)
         {
            curPixel = 0;
         }
         return this.bitmapData.getPixel(curPixel % this.bitmapData.width,curPixel / this.bitmapData.width) / 16777216;
      }
      
      public function get width() : int
      {
         return this.bitmapData.width;
      }
      
      public function get height() : int
      {
         return this.bitmapData.height;
      }
      
      public function getIntAt(x:Number, y:Number) : int
      {
         return this.bitmapData.getPixel(x % this.bitmapData.width,y % this.bitmapData.height);
      }
      
      public function getNumberAt(x:Number, y:Number) : Number
      {
         return this.bitmapData.getPixel(x % this.bitmapData.width,y % this.bitmapData.height) / 16777216;
      }
      
      public function getBitmapData() : BitmapData
      {
         return this.bitmapData;
      }
      
      public function get seed() : uint
      {
         return this._seed;
      }
      
      public function set seed(n:uint) : void
      {
         this._seed = n;
      }
      
      public function destroy() : void
      {
         this.bitmapData.dispose();
         this.bitmapData = null;
      }
   }
}

