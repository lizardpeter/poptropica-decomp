package com.poptropica.interfaces
{
   import flash.display.BitmapData;
   
   public interface INativeAppMethods
   {
      
      function get invokeURLArgs() : Array;
      
      function get canExportToCameraRoll() : Boolean;
      
      function exportToCameraRoll(param1:BitmapData, param2:Function = null, param3:Function = null) : Boolean;
   }
}

