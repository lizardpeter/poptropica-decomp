package com.poptropica.platformSpecific
{
   import com.poptropica.interfaces.IPlatform;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import org.assetloader.core.ILoader;
   import org.assetloader.loaders.SWFLoader;
   
   public class Platform implements IPlatform
   {
      
      protected var _classes:Dictionary;
      
      protected var _propsArray:Array;
      
      public function Platform()
      {
         super();
         _classes = new Dictionary();
         _classes[ILoader] = SWFLoader;
      }
      
      public function getInstance(param1:Class, param2:Object = null) : Object
      {
         if(_classes[param1])
         {
            if(param2)
            {
               _propsArray = param2 as Array;
               switch(int(_propsArray.length) - 1)
               {
                  case 0:
                     return new _classes[param1](_propsArray[0]);
                  case 1:
                     return new _classes[param1](_propsArray[0],_propsArray[1]);
                  case 2:
                     return new _classes[param1](_propsArray[0],_propsArray[1],_propsArray[2]);
                  case 3:
                     return new _classes[param1](_propsArray[0],_propsArray[1],_propsArray[2],_propsArray[3]);
               }
            }
            return new _classes[param1]();
         }
         trace("WARNING :: Platform :: getInstance : No class found for:" + param1);
         return null;
      }
      
      public function checkClass(param1:Class) : Boolean
      {
         if(_classes[param1])
         {
            return true;
         }
         return false;
      }
   }
}

