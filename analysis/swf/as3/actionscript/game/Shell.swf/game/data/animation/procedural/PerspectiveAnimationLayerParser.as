package game.data.animation.procedural
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.util.DataUtils;
   
   public class PerspectiveAnimationLayerParser
   {
      
      public function PerspectiveAnimationLayerParser()
      {
         super();
      }
      
      public function parse(param1:XML, param2:DisplayObjectContainer) : Vector.<PerspectiveAnimationLayerData>
      {
         var _loc7_:XML = null;
         var _loc5_:PerspectiveAnimationLayerData = null;
         var _loc6_:uint = 0;
         var _loc4_:Vector.<PerspectiveAnimationLayerData> = new Vector.<PerspectiveAnimationLayerData>();
         var _loc3_:XMLList = param1.children() as XMLList;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length())
         {
            _loc7_ = _loc3_[_loc6_];
            _loc5_ = new PerspectiveAnimationLayerData();
            _loc5_.id = DataUtils.getString(_loc7_.attribute("id"));
            _loc5_.displayObject = getChild(param2,DataUtils.getString(_loc7_.displayObject));
            _loc5_.property = DataUtils.getString(_loc7_.property);
            _loc5_.offset = getValueFromProperty(DataUtils.getString(_loc7_.offset),param2);
            _loc5_.multiplier = DataUtils.getNumber(_loc7_.multiplier);
            _loc5_.operation = Math[DataUtils.getString(_loc7_.operation)];
            _loc4_.push(_loc5_);
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function getChild(param1:DisplayObjectContainer, param2:String) : DisplayObjectContainer
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param2.split(".");
         var _loc5_:MovieClip = param1 as MovieClip;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc5_[_loc3_[_loc4_]];
            _loc4_++;
         }
         return _loc5_;
      }
      
      public function getChildProperty(param1:DisplayObjectContainer, param2:String) : *
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param2.split(".");
         var _loc5_:* = param1 as MovieClip;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc5_[_loc3_[_loc4_]];
            if(!(_loc5_ is MovieClip))
            {
               return _loc5_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function getValueFromProperty(param1:*, param2:DisplayObjectContainer) : Number
      {
         if(!isNaN(param1))
         {
            return Number(param1);
         }
         return getChildProperty(param2,param1);
      }
   }
}

