package com.poptropica.interfaces
{
   public interface IPlatform
   {
      
      function getInstance(param1:Class, param2:Object = null) : Object;
      
      function checkClass(param1:Class) : Boolean;
   }
}

