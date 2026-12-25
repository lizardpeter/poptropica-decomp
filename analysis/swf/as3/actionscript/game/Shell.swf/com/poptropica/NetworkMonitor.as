package com.poptropica
{
   import com.poptropica.interfaces.INetworkMonitor;
   import org.osflash.signals.Signal;
   
   public class NetworkMonitor implements INetworkMonitor
   {
      
      private var _statusUpdate:Signal = new Signal(Boolean);
      
      private var _networkAvailable:Boolean = false;
      
      public function NetworkMonitor()
      {
         super();
      }
      
      public function get networkAvailable() : Boolean
      {
         return _networkAvailable;
      }
      
      public function set networkAvailable(param1:Boolean) : void
      {
         if(_networkAvailable != param1)
         {
            _networkAvailable = param1;
            _statusUpdate.dispatch(param1);
         }
      }
      
      public function get statusUpdate() : Signal
      {
         return _statusUpdate;
      }
      
      public function init(param1:String) : void
      {
      }
      
      public function start() : void
      {
      }
      
      public function stop() : void
      {
      }
   }
}

