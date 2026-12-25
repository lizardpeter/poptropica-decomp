package com.poptropica
{
   import org.osflash.signals.Signal;
   
   public class Assert
   {
      
      public static var errorThrown:Signal = new Signal(String,String);
      
      public function Assert()
      {
         super();
      }
      
      public static function assert(param1:Boolean, param2:String, param3:String = null) : void
      {
         if(!param1)
         {
            error(param2,param3);
         }
      }
      
      public static function error(param1:String, param2:String = null) : void
      {
         errorThrown.dispatch(param1,param2);
         throw new Error(param1);
      }
   }
}

