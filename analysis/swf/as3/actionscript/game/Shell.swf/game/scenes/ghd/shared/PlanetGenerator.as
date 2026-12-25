package game.scenes.ghd.shared
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.filters.BlurFilter;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import game.util.GeomUtils;
   
   public class PlanetGenerator
   {
      
      public var landColors:Array = [4287277904,4288137426,4292784235,4292956177,4289495762,4286867767,4291284673,4283995426,4290688137,4285624405,4283983482];
      
      public var waterColors:Array = [4281296256,4286298566,4292246851,4283245077,4285880512,4284827950,4288587929,4290105412,4282231249,4288320116,4287401634];
      
      public function PlanetGenerator()
      {
         super();
      }
      
      public function create(seed:uint) : Sprite
      {
         var py:int = 0;
         var px:int = 0;
         var data:BitmapData = new BitmapData(1,10,false,0);
         data.noise(seed,0,255,7,true);
         var sprite:Sprite = new Sprite();
         var radius:int = RandomBMD.integer(data,0,0,25,75);
         var variation1:Number = RandomBMD.random(data,0,0);
         var variation2:Number = RandomBMD.random(data,0,1);
         var textureSeed:uint = data.getPixel(0,2);
         var colorIndex:int = RandomBMD.integer(data,0,3,0,waterColors.length - 1);
         var landColor:uint = uint(landColors[colorIndex]);
         var waterColor:uint = uint(waterColors[colorIndex]);
         var baseSize:uint = Math.round(60 * (variation1 + 0.2));
         var baseSizeOffset:uint = Math.round(baseSize * (2 * variation2 + 1));
         var colorChannels:uint = 8 + Math.ceil(7 * variation1);
         var surface:BitmapData = new BitmapData(radius * 2,radius * 2,true,waterColor);
         var land:BitmapData = new BitmapData(radius * 2,radius * 2,false,4278190080);
         land.perlinNoise(baseSize,baseSize,4,textureSeed,false,true,0,true);
         surface.threshold(land,land.rect,new Point(0,0),">",4286019447,landColor);
         surface.applyFilter(surface,surface.rect,new Point(0,0),new BlurFilter(1.5,1.5,3));
         var atmosphere1:BitmapData = new BitmapData(radius * 2,radius * 2,true,16777215);
         atmosphere1.perlinNoise(baseSizeOffset,baseSize,1,textureSeed + 1,false,true,colorChannels,true);
         var atmosphere2:BitmapData = new BitmapData(radius * 2,radius * 2,false,16777215);
         atmosphere2.perlinNoise(baseSizeOffset * 0.5,baseSize * 0.5,1,textureSeed + 2,false,false,colorChannels,true);
         atmosphere1.draw(atmosphere2,null,null,"difference");
         surface.draw(atmosphere1,null,null,"overlay");
         var shape:Shape = new Shape();
         shape.graphics.beginFill(0,0.2);
         shape.graphics.drawCircle(0,0,radius);
         shape.graphics.drawCircle(radius / 4,-radius / 4,radius);
         shape.graphics.endFill();
         surface.draw(shape,new Matrix(1,0,0,1,radius,radius),null,"normal",null,true);
         land.dispose();
         atmosphere1.dispose();
         atmosphere2.dispose();
         data.dispose();
         for(py = surface.width - 1; py > -1; )
         {
            for(px = surface.height - 1; px > -1; )
            {
               if(GeomUtils.distSquared(px,py,radius,radius) > radius * radius)
               {
                  surface.setPixel32(px,py,0);
               }
               px--;
            }
            py--;
         }
         var bitmap:Bitmap = new Bitmap(surface);
         bitmap.x = -bitmap.width / 2;
         bitmap.y = -bitmap.height / 2;
         sprite.addChild(bitmap);
         shape.graphics.clear();
         shape.graphics.beginFill(0,0);
         shape.graphics.lineStyle(3,0,1);
         shape.graphics.drawCircle(0,0,radius);
         shape.graphics.endFill();
         sprite.addChild(shape);
         return sprite;
      }
   }
}

