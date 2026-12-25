package game.data.comm
{
   import com.novafusion.net.amfphp.Call;
   
   public class PopRequest
   {
      
      private var requestMethod:String;
      
      private var requestPayload:Object;
      
      private var requestResultHandler:Function;
      
      private var requestCall:Call;
      
      public function PopRequest(param1:String = null, param2:Object = null, param3:Function = null, param4:Call = null)
      {
         super();
         requestMethod = param1;
         requestPayload = param2;
         requestResultHandler = param3;
         requestCall = param4;
      }
      
      public function get method() : String
      {
         return requestMethod;
      }
      
      public function set method(param1:String) : void
      {
         requestMethod = param1;
      }
      
      public function get payload() : Object
      {
         return requestPayload;
      }
      
      public function set payload(param1:Object) : void
      {
         requestPayload = param1;
      }
      
      public function get handler() : Function
      {
         return requestResultHandler;
      }
      
      public function set handler(param1:Function) : void
      {
         requestResultHandler = param1;
      }
      
      public function get call() : Call
      {
         return requestCall;
      }
      
      public function set call(param1:Call) : void
      {
         requestCall = param1;
      }
      
      public function toString() : String
      {
         return "[PopRequest method=" + method + ", payload=" + payload + " handler=" + handler + " call=" + call;
      }
   }
}

