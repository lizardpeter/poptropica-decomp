package com.poptropica.interfaces
{
   import org.osflash.signals.Signal;
   
   public interface INetworkMonitor
   {
      
      function get networkAvailable() : Boolean;
      
      function set networkAvailable(param1:Boolean) : void;
      
      function get statusUpdate() : Signal;
      
      function init(param1:String) : void;
      
      function start() : void;
      
      function stop() : void;
   }
}

