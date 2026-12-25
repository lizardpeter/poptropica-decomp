package game.proxy
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import game.util.PlatformUtils;
   import org.osflash.signals.natives.NativeSignal;
   
   public class Connection
   {
      
      private var _loader:URLLoader;
      
      public var loaded:NativeSignal;
      
      public var error:NativeSignal;
      
      public var secure:NativeSignal;
      
      public var prefix:String = "";
      
      public function Connection()
      {
         super();
         _loader = new URLLoader();
         loaded = new NativeSignal(_loader,"complete",Event);
         loaded.add(handleLoaded);
         error = new NativeSignal(_loader,"ioError",IOErrorEvent);
         error.add(handleError);
         secure = new NativeSignal(_loader,"securityError",SecurityErrorEvent);
         secure.add(handleSecurityError);
      }
      
      public function destroy() : void
      {
         _loader = null;
         loaded.removeAll();
         error.removeAll();
      }
      
      public function connect(param1:String, param2:URLVariables = null, param3:String = "POST", param4:Function = null, param5:Function = null) : void
      {
         var _loc7_:String = param1;
         if(PlatformUtils.isMobileOS)
         {
            _loc7_ = prefix + param1;
         }
         var _loc6_:URLRequest = new URLRequest(_loc7_);
         _loc6_.method = param3;
         if(param2 != null)
         {
            _loc6_.data = param2;
         }
         loadRequest(_loc6_,param4,param5);
      }
      
      public function loadRequest(param1:URLRequest, param2:Function = null, param3:Function = null) : void
      {
         if(Boolean(param2))
         {
            loaded.addOnce(param2);
         }
         if(Boolean(param3))
         {
            error.addOnce(param3);
         }
         _loader.load(param1);
      }
      
      private function dbug(... rest) : void
      {
         var _loc2_:String = rest.join(" ");
         if(ExternalInterface.available)
         {
            ExternalInterface.call("dbug",_loc2_);
         }
         trace(_loc2_);
      }
      
      private function handleError(param1:IOErrorEvent) : void
      {
         dbug("Connection :: Unable to connect to network.",param1.text);
      }
      
      private function handleLoaded(param1:Event) : void
      {
      }
      
      private function handleSecurityError(param1:SecurityErrorEvent) : void
      {
         dbug("security:",param1.text);
      }
   }
}

