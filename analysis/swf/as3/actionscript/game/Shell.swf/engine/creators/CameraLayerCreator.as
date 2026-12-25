package engine.creators
{
   import ash.core.Entity;
   import engine.components.CameraLayer;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.components.SpatialWrap;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Rectangle;
   import game.data.display.BitmapWrapper;
   import game.util.DisplayUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   
   public class CameraLayerCreator
   {
      
      public function CameraLayerCreator()
      {
         super();
      }
      
      public static function adjustScaleForRate(param1:Spatial, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number) : void
      {
         var _loc8_:Number = param4;
         var _loc9_:Number = param6;
         if(param5 / param7 > param4 / param6)
         {
            _loc8_ = param5;
            _loc9_ = param7;
         }
         _loc8_ /= param2;
         param1.scale = (_loc8_ + _loc9_ * param3 - _loc8_ * param3) / _loc9_;
      }
      
      public static function adjustOffsetForScaleAndRate(param1:SpatialOffset, param2:Number, param3:Number, param4:Number, param5:Number) : void
      {
         param1.x = param1._baseX - param4 / param2 * 0.5 * (1 - param2) * (1 - param3);
         param1.y = param1._baseY - param5 / param2 * 0.5 * (1 - param2) * (1 - param3);
      }
      
      public function create(param1:DisplayObjectContainer, param2:Number = 1, param3:String = "", param4:Boolean = false, param5:Number = NaN, param6:Number = NaN, param7:Number = 0, param8:Number = 0, param9:Number = 1, param10:Number = 0, param11:Number = 0, param12:Number = 1, param13:Number = 0, param14:int = 512, param15:Number = 0, param16:Number = 0, param17:Boolean = true, param18:Boolean = false, param19:Boolean = true, param20:Number = 0, param21:Number = 0) : Entity
      {
         var _loc25_:BitmapWrapper = null;
         var _loc32_:Number = NaN;
         var _loc26_:Entity = new Entity();
         var _loc22_:CameraLayer = new CameraLayer();
         _loc22_.rate = param2;
         _loc26_.add(_loc22_);
         trace("Setting up " + param3 + " layer");
         var _loc28_:Spatial = new Spatial();
         _loc28_.x = 0;
         _loc28_.y = 0;
         _loc26_.add(_loc28_);
         _loc26_.add(new Id(param3));
         var _loc27_:SpatialOffset = new SpatialOffset();
         _loc27_._baseX = param7;
         _loc27_._baseY = param8;
         _loc26_.add(_loc27_);
         if(param18)
         {
            param17 = false;
            param1.width = param15;
            param1.height = param16;
         }
         var _loc23_:Boolean = param15 > 0 && param16 > 0;
         var _loc24_:Boolean = param10 == 0 && param11 == 0;
         var _loc29_:Boolean = param1.width > 0 && param1.height > 0;
         var _loc31_:Boolean = param17 && _loc23_ && _loc24_ && _loc29_;
         if(_loc31_)
         {
            adjustScaleForRate(_loc28_,param9,param2,param15,param16,param5,param6);
            adjustOffsetForScaleAndRate(_loc27_,param9,param2,param15,param16);
         }
         else
         {
            _loc27_.x = param7;
            _loc27_.y = param8;
         }
         var _loc30_:Display = new Display();
         if(param4)
         {
            if(PerformanceUtils.qualityLevel < 40)
            {
               param12 *= 0.5;
            }
            _loc32_ = param9 * param12 * _loc28_.scale;
            if(PlatformUtils.isMobileOS && param19)
            {
               _loc25_ = DisplayUtils.convertToTiledBitmap(param1,param14,param14,_loc32_,param13,new Rectangle(param20 * param2,param21 * param2,param5,param6));
            }
            else
            {
               _loc25_ = DisplayUtils.convertToBitmapSprite(param1,new Rectangle(param20 * param2,param21 * param2,param5,param6),_loc32_,true);
               if(!_loc25_)
               {
                  throw new Error("CameraLayerCreator :: create() :: Layer <" + param3 + "> has a width/height = 0. It\'s empty!");
               }
            }
            _loc25_.sprite.mouseChildren = false;
            _loc30_.displayObject = _loc25_.sprite;
            _loc30_.bitmapWrapper = _loc25_;
         }
         else
         {
            _loc30_.displayObject = param1;
         }
         _loc26_.add(_loc30_);
         if(param10 || param11)
         {
            _loc26_.add(new SpatialWrap(param10,param11));
         }
         return _loc26_;
      }
   }
}

