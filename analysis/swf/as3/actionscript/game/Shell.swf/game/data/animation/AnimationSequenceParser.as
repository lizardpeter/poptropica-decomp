package game.data.animation
{
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public class AnimationSequenceParser
   {
      
      public static const DEFAULT:String = "default";
      
      public function AnimationSequenceParser()
      {
         super();
      }
      
      public static function parse(param1:XML) : AnimationSequence
      {
         var _loc7_:XML = null;
         var _loc4_:AnimationData = null;
         var _loc6_:uint = 0;
         var _loc2_:Number = NaN;
         var _loc3_:AnimationSequence = new AnimationSequence();
         _loc3_.loop = DataUtils.getBoolean(param1.attribute("loop"));
         _loc3_.random = DataUtils.getBoolean(param1.attribute("random"));
         var _loc5_:XMLList = param1.children();
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length())
         {
            _loc7_ = _loc5_[_loc6_];
            _loc4_ = new AnimationData();
            _loc2_ = DataUtils.getNumber(_loc7_.attribute("duration"));
            _loc4_.duration = isNaN(_loc2_) ? 0 : _loc2_;
            _loc4_.animClass = AnimationSequenceParser.checkType(DataUtils.getString(_loc7_));
            _loc3_.add(_loc4_);
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function checkType(param1:String) : Class
      {
         var _loc2_:Class = null;
         switch(param1)
         {
            case "default":
               _loc2_ = null;
               break;
            case null:
               _loc2_ = null;
               break;
            default:
               _loc2_ = ClassUtils.getClassByName(param1);
         }
         return _loc2_;
      }
   }
}

