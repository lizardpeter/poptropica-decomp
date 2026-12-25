package game.util
{
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class ClassUtils
   {
      
      public function ClassUtils()
      {
         super();
      }
      
      public static function getClassByName(param1:String) : Class
      {
         if(param1)
         {
            try
            {
               return getDefinitionByName(param1) as Class;
            }
            catch(error:Error)
            {
               trace("ERROR: ClassUtils::getClassByName() could not get a class for",param1);
               trace(error.getStackTrace());
            }
         }
         return null;
      }
      
      public static function getNameByObject(param1:*) : String
      {
         if(param1)
         {
            try
            {
               return getQualifiedClassName(param1);
            }
            catch(error:Error)
            {
               trace("ERROR: ClassUtils::getNameByObject() could not get a name for",param1);
               trace(error.getStackTrace());
            }
         }
         return null;
      }
      
      public static function getClassByObject(param1:*) : Class
      {
         if(param1)
         {
            try
            {
               return getDefinitionByName(getQualifiedClassName(param1)) as Class;
            }
            catch(error:Error)
            {
               trace("ERROR: ClassUtils::getClassByObject() could not get a class for",param1);
               trace(error.getStackTrace());
            }
         }
         return null;
      }
   }
}

