package game.data.comm
{
   import flash.net.URLVariables;
   import game.proxy.GatewayConstants;
   import game.util.DataUtils;
   
   public class PopResponse
   {
      
      private static const NEWBORN_STATUS:int = 0;
      
      private var responseStatus:int;
      
      private var responseData:URLVariables;
      
      private var responseError:Object;
      
      public function PopResponse(param1:int = 0, param2:URLVariables = null, param3:Object = null)
      {
         super();
         responseStatus = param1;
         responseData = param2;
         responseError = param3;
      }
      
      public function get isValid() : Boolean
      {
         return 0 != status;
      }
      
      public function get succeeded() : Boolean
      {
         return 7 == status;
      }
      
      public function get status() : int
      {
         return responseStatus;
      }
      
      public function set status(param1:int) : void
      {
         responseStatus = param1;
      }
      
      public function get data() : URLVariables
      {
         return responseData;
      }
      
      public function set data(param1:URLVariables) : void
      {
         responseData = param1;
         if(0 == status)
         {
            status = 21;
         }
      }
      
      public function get error() : Object
      {
         return responseError;
      }
      
      public function set error(param1:Object) : void
      {
         responseError = param1;
         if(0 == status)
         {
            status = 21;
         }
      }
      
      public function updateFromObject(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            switch(_loc2_)
            {
               case "status":
                  status = DataUtils.useNumber(param1.status,22);
                  break;
               case "error":
                  error = param1.error;
                  break;
               default:
                  if(!data)
                  {
                     data = new URLVariables();
                  }
                  data[_loc2_] = param1[_loc2_];
            }
         }
      }
      
      public function toString() : String
      {
         var _loc1_:String = "[PopResponse status: ";
         if(0 == responseStatus)
         {
            _loc1_ += "uninitialized";
         }
         else
         {
            _loc1_ += GatewayConstants.resultNameForCode(status) + ",";
         }
         if(responseError)
         {
            _loc1_ += " error: " + JSON.stringify(responseError);
         }
         if(responseData)
         {
            _loc1_ += " data: " + unescape(responseData.toString());
         }
         return _loc1_ + "]";
      }
   }
}

