package engine.util
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class CollisionDetection
   {
      
      public function CollisionDetection()
      {
         super();
      }
      
      public static function getCollisionRect(param1:DisplayObject, param2:DisplayObject, param3:DisplayObjectContainer, param4:Boolean = false, param5:int = 255) : Rectangle
      {
         var _loc11_:Rectangle = param1.getBounds(param3);
         var _loc12_:Rectangle = param2.getBounds(param3);
         var _loc8_:Rectangle = _loc11_.intersection(_loc12_);
         if(!param4)
         {
            return _loc8_;
         }
         _loc8_.x = Math.floor(_loc8_.x);
         _loc8_.y = Math.floor(_loc8_.y);
         _loc8_.width = Math.ceil(_loc8_.width);
         _loc8_.height = Math.ceil(_loc8_.height);
         if(_loc8_.isEmpty())
         {
            return _loc8_;
         }
         var _loc6_:Matrix = param3.transform.concatenatedMatrix.clone();
         _loc6_.invert();
         var _loc10_:Matrix = param1.transform.concatenatedMatrix.clone();
         _loc10_.concat(_loc6_);
         var _loc13_:Matrix = param2.transform.concatenatedMatrix.clone();
         _loc13_.concat(_loc6_);
         _loc10_.translate(-_loc8_.x,-_loc8_.y);
         _loc13_.translate(-_loc8_.x,-_loc8_.y);
         var _loc7_:BitmapData = new BitmapData(_loc8_.width,_loc8_.height,false);
         _loc7_.draw(param1,_loc10_,new ColorTransform(1,1,1,1,255,-255,-255,param5),"normal");
         _loc7_.draw(param2,_loc13_,new ColorTransform(1,1,1,1,255,255,255,param5),"difference");
         var _loc9_:Rectangle = _loc7_.getColorBoundsRect(4294967295,4278255615);
         _loc9_.offset(_loc8_.x,_loc8_.y);
         return _loc9_;
      }
      
      private static function getAlphaMap(param1:DisplayObject, param2:Rectangle, param3:uint, param4:DisplayObjectContainer) : BitmapData
      {
         var _loc5_:Matrix = param4.transform.concatenatedMatrix.clone();
         _loc5_.invert();
         var _loc8_:Matrix = param1.transform.concatenatedMatrix.clone();
         _loc8_.concat(_loc5_);
         _loc8_.translate(-param2.x,-param2.y);
         var _loc6_:BitmapData = new BitmapData(param2.width,param2.height,true,0);
         _loc6_.draw(param1,_loc8_);
         var _loc7_:BitmapData = new BitmapData(param2.width,param2.height,false,0);
         _loc7_.copyChannel(_loc6_,_loc6_.rect,new Point(0,0),8,param3);
         return _loc7_;
      }
      
      public static function getCollisionPoint(param1:DisplayObject, param2:DisplayObject, param3:DisplayObjectContainer, param4:Boolean = false, param5:Number = 0) : Point
      {
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc7_:Rectangle = getCollisionRect(param1,param2,param3,param4,param5);
         if(_loc7_ != null && _loc7_.size.length > 0)
         {
            _loc6_ = (_loc7_.left + _loc7_.right) / 2;
            _loc8_ = (_loc7_.top + _loc7_.bottom) / 2;
            return new Point(_loc6_,_loc8_);
         }
         return null;
      }
      
      public static function isColliding(param1:DisplayObject, param2:DisplayObject, param3:DisplayObjectContainer, param4:Boolean = false, param5:Number = 0) : Boolean
      {
         var _loc6_:Rectangle = getCollisionRect(param1,param2,param3,param4,param5);
         if(_loc6_ != null && _loc6_.size.length > 0)
         {
            return true;
         }
         return false;
      }
   }
}

