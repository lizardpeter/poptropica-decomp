package com.poptropica.platformSpecific.mobile
{
   import air.net.URLMonitor;
   import com.poptropica.NetworkMonitor;
   import flash.events.StatusEvent;
   import flash.net.URLRequest;
   
   public class MobileNetworkMonitor extends NetworkMonitor
   {
      
      protected var monitor:URLMonitor;
      
      public function MobileNetworkMonitor()
      {
         super();
      }
      
      protected function onMonitorStatus(param1:StatusEvent) : void
      {
         if(networkAvailable != monitor.available)
         {
            trace("\nMobileNetworkMonitor NETWORK STATUS:",monitor.available ? "up" : "down");
         }
         else
         {
            trace("MobileNetworkMonitor ===> MONITOR STATUS UNCHANGED",networkAvailable);
         }
         networkAvailable = monitor.available;
      }
      
      override public function init(param1:String) : void
      {
         super.init(param1);
         var _loc2_:URLRequest = new URLRequest(param1);
         _loc2_.method = "HEAD";
         monitor = new URLMonitor(_loc2_);
         monitor.addEventListener("status",onMonitorStatus);
      }
      
      override public function start() : void
      {
         trace("\nMobileNetworkMonitor START");
         monitor.start();
      }
      
      override public function stop() : void
      {
         monitor.stop();
      }
   }
}

