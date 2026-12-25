package game.util
{
   public class StringUtil
   {
      
      public static const NEW_LINE:String = "\n";
      
      public function StringUtil()
      {
         super();
      }
      
      public static function removeLast(param1:String) : String
      {
         return param1.substring(0,param1.length - 1);
      }
      
      public static function removeFirst(param1:String) : String
      {
         return param1.substring(1,param1.length);
      }
      
      public static function removeWhiteSpace(param1:String) : String
      {
         var _loc2_:RegExp = /[\s\r\n]*/gim;
         return param1.replace(_loc2_,"");
      }
      
      public static function UCFirst(param1:String) : String
      {
         return param1 ? param1.charAt(0).toUpperCase() + param1.substr(1) : "";
      }
      
      public static function toLowerCamelCase(param1:String) : String
      {
         return param1.substr(0,1).toLowerCase() + param1.substr(1);
      }
      
      public static function toUpperCamelCase(param1:String) : String
      {
         return param1.substr(0,1).toUpperCase() + param1.substr(1);
      }
   }
}

