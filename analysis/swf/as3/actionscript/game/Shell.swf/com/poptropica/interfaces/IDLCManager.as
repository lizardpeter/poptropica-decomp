package com.poptropica.interfaces
{
   public interface IDLCManager
   {
      
      function checkForUpdates(param1:Function) : void;
      
      function deleteContent(param1:String, param2:Function) : void;
      
      function restoreAllPurchases(param1:Function = null, param2:Function = null) : void;
      
      function isInstalled(param1:String) : Boolean;
      
      function setFileInstalled(param1:String, param2:Boolean, param3:Boolean = true) : void;
      
      function setPurchased(param1:String, param2:Boolean, param3:Boolean = true) : void;
      
      function setCheckSum(param1:String, param2:String, param3:Boolean = true) : void;
      
      function getPackagedFileState(param1:String) : String;
      
      function isContent(param1:String) : Boolean;
   }
}

