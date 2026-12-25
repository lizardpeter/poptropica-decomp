package avmplus
{
   public class DescribeTypeJSON
   {
      
      public static var available:Boolean = describeTypeJSON != null;
      
      public static const INSTANCE_FLAGS:uint = INCLUDE_BASES | INCLUDE_INTERFACES | INCLUDE_VARIABLES | INCLUDE_ACCESSORS | INCLUDE_METHODS | INCLUDE_METADATA | INCLUDE_CONSTRUCTOR | INCLUDE_TRAITS | USE_ITRAITS | HIDE_OBJECT;
      
      public static const CLASS_FLAGS:uint = INCLUDE_INTERFACES | INCLUDE_VARIABLES | INCLUDE_ACCESSORS | INCLUDE_METHODS | INCLUDE_METADATA | INCLUDE_TRAITS | HIDE_OBJECT;
      
      public function DescribeTypeJSON()
      {
         super();
      }
      
      public function describeType(target:Object, flags:uint) : Object
      {
         return describeTypeJSON(target,flags);
      }
      
      public function getInstanceDescription(type:Class) : Object
      {
         return describeTypeJSON(type,INSTANCE_FLAGS);
      }
      
      public function getClassDescription(type:Class) : Object
      {
         return describeTypeJSON(type,CLASS_FLAGS);
      }
   }
}

