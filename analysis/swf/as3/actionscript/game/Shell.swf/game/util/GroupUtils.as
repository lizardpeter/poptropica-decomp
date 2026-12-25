package game.util
{
   import engine.group.DisplayGroup;
   
   public class GroupUtils
   {
      
      public function GroupUtils()
      {
         super();
      }
      
      public static function generateGroupPrefixFromClassPath(param1:*) : String
      {
         var _loc2_:String = ClassUtils.getNameByObject(param1);
         var _loc3_:Array = _loc2_.split(".");
         var _loc4_:String = _loc3_[_loc3_.length - 1];
         _loc3_.shift();
         _loc3_[_loc3_.length - 1] = _loc4_.split("::")[0];
         return _loc3_.join("/") + "/";
      }
      
      public static function replaceGroupPrefixString(param1:String, param2:DisplayGroup) : String
      {
         var _loc4_:String = "GROUP_PREFIX";
         var _loc3_:String = param2.groupPrefix.substring(0,param2.groupPrefix.length - 1);
         return param1.replace(_loc4_,_loc3_);
      }
   }
}

