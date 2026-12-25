package game.managers
{
   import engine.ShellApi;
   import engine.util.Command;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.NetStatusEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestHeader;
   import flash.net.URLVariables;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.data.comm.PopRequest;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.proxy.Connection;
   import game.proxy.PopGateway;
   import game.proxy.UploadPostHelper;
   
   public class GatewayManager
   {
      
      public static const OFFLINE_STATUS:uint = 1;
      
      public static const GUEST_STATUS:uint = 2;
      
      public static const LOGGED_IN_STATUS:uint = 3;
      
      public var queuedMessages:Vector.<Object> = new Vector.<Object>(0);
      
      private var shellApi:ShellApi;
      
      private var gateway:PopGateway;
      
      private var pendingRequests:Dictionary;
      
      public var connected:Boolean = true;
      
      public function GatewayManager(param1:ShellApi, param2:String = "")
      {
         super();
         this.shellApi = param1;
         gateway = new PopGateway(this,onServiceStatus);
         gateway.responsePending.add(onGatewayResponse);
         this.gatewayURL = param2;
         pendingRequests = new Dictionary();
         if(param1.networkMonitor)
         {
            param1.networkMonitor.statusUpdate.add(onNetworkMonitorStatus);
         }
      }
      
      public function get credentials() : Object
      {
         var _loc1_:ProfileData = shellApi.profileManager.active;
         return {
            "login":_loc1_.login,
            "pass_hash":_loc1_.pass_hash,
            "dbid":_loc1_.dbid
         };
      }
      
      public function set gatewayURL(param1:String) : void
      {
         gateway.gatewayURL = param1;
      }
      
      public function get gatewayURL() : String
      {
         return gateway.gatewayURL;
      }
      
      private function get loginStatus() : uint
      {
         if(connected)
         {
            return credentials && credentials.dbid ? 3 : 2;
         }
         return 1;
      }
      
      public function requestWithID(param1:int) : PopRequest
      {
         if(-1 < param1)
         {
            return pendingRequests[String(param1)];
         }
         return null;
      }
      
      public function requestService(param1:String, param2:Object, param3:Function) : int
      {
         var _loc7_:PopRequest = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:PopResponse = new PopResponse(22);
         if(1 == loginStatus)
         {
            _loc6_.error = "gateway offline";
         }
         else
         {
            _loc7_ = new PopRequest(param1,param2,param3);
            _loc7_.call = gateway[param1](param2);
            if(_loc7_.call.fault)
            {
               _loc6_.error = _loc7_.call.fault;
            }
            else
            {
               _loc4_ = String(_loc7_.call.callId);
               pendingRequests[_loc4_] = _loc7_;
               _loc5_ = int(_loc7_.call.callId);
            }
         }
         if(_loc6_.error)
         {
            if(Boolean(param3))
            {
               param3.apply(null,[_loc6_]);
            }
            else
            {
               trace("GatewayManager::requestService(): no resultHandler for",param1 + ". response:",_loc6_.toString());
            }
         }
         return _loc5_;
      }
      
      public function cancelService(param1:int) : void
      {
         trace("GatewayManager:cancelService() deletes call ID",param1);
         delete pendingRequests[String(param1)];
      }
      
      public function makeAuthorizedConnection(param1:String, param2:URLVariables, param3:Function = null) : void
      {
         var _loc4_:PopResponse = null;
         if(3 != loginStatus)
         {
            if(Boolean(param3))
            {
               _loc4_ = new PopResponse(41,null,"Not logged in, can\'t send " + (param2 ? param2.toString() : "") + " to " + param1);
               _loc4_.updateFromObject({"vars":param2});
               param3.apply(null,[_loc4_]);
            }
         }
         else
         {
            if(0 != param1.indexOf("https"))
            {
               trace("GatewayManager::makeAuthorizedConnection() ERROR! BIG ERROR!",param1,"is not using a secure protocol!");
            }
            param2.login = credentials.login;
            param2.pass_hash = credentials.pass_hash;
            param2.dbid = credentials.dbid;
            makeConnection(param1,param2,param3);
         }
      }
      
      public function makeConnection(param1:String, param2:URLVariables, param3:Function = null) : void
      {
         var _loc4_:PopResponse = null;
         if(1 == loginStatus)
         {
            _loc4_ = new PopResponse(22,null,"Offline, can\'t send " + (param2 ? param2.toString() : "null") + " to " + param1);
            if(Boolean(param3))
            {
               param3.apply(null,[_loc4_]);
            }
         }
         else
         {
            new Connection().connect(param1,param2,"POST",Command.create(onConnectionData,param3),Command.create(onPOSTError,param3));
         }
      }
      
      public function sendJPG(param1:String, param2:ByteArray, param3:Object, param4:Function = null) : void
      {
         var _loc6_:PopResponse = null;
         var _loc5_:Connection = null;
         var _loc7_:URLRequest = null;
         if(1 == loginStatus)
         {
            _loc6_ = new PopResponse(22,null,"Offline, can\'t send image data to " + param1);
            if(Boolean(param4))
            {
               param4.apply(null,[_loc6_]);
            }
         }
         else
         {
            _loc5_ = new Connection();
            _loc7_ = new URLRequest(param1);
            _loc7_.contentType = "multipart/form-data; boundary=" + UploadPostHelper.getBoundary();
            _loc7_.requestHeaders.push(new URLRequestHeader("Cache-Control","no-cache"));
            _loc7_.method = "POST";
            _loc7_.data = UploadPostHelper.getPostData("landImage.jpg",param2,param3);
            _loc5_.loadRequest(_loc7_,Command.create(onConnectionData,param4),Command.create(onPOSTError,param4));
         }
      }
      
      private function onGatewayResponse(param1:uint, param2:PopResponse) : void
      {
         var _loc3_:PopRequest = pendingRequests[String(param1)];
         if(_loc3_)
         {
            trace("GatewayManager triggers callback for callId",param1,"with response",param2.toString(),"to request",_loc3_.toString());
            if(Boolean(_loc3_.handler))
            {
               _loc3_.handler.apply(null,[param2]);
            }
            else
            {
               trace("GatewayManager [Info] - no callback found for",_loc3_.toString());
            }
            delete pendingRequests[param1];
         }
         else
         {
            trace("GatewayManager received a gateway response it wasn\'t expecting",param1,param2.toString());
         }
      }
      
      private function onConnectionData(param1:Event, param2:Function) : void
      {
         var _loc5_:Object = null;
         var _loc4_:PopResponse = new PopResponse(7);
         var _loc3_:String = (param1.target as URLLoader).data as String;
         if(_loc3_)
         {
            try
            {
               _loc4_.data = new URLVariables(_loc3_);
            }
            catch(e:Error)
            {
               trace("GatewayManager :: Connection Error : " + e);
               try
               {
                  _loc5_ = JSON.parse(_loc3_);
                  _loc4_.data = new URLVariables();
                  _loc4_.data.info = _loc5_;
               }
               catch(e:*)
               {
                  trace("GatewayManager Connection Error:",e);
               }
            }
         }
         if(Boolean(param2))
         {
            param2.apply(null,[_loc4_]);
         }
         else
         {
            trace("GatewayManager :: onConnectionData(): received",_loc3_);
         }
      }
      
      private function onPOSTError(param1:IOErrorEvent, param2:Function) : void
      {
         trace("GatewayManager::onPOSTError()",JSON.stringify(param1));
         var _loc3_:PopResponse = new PopResponse(22);
         _loc3_.error = param1.text;
         if(Boolean(param2))
         {
            param2.apply(null,[_loc3_]);
         }
         else
         {
            trace("GatewayManager :: onPOSTError():",_loc3_.toString());
         }
      }
      
      private function onServiceStatus(param1:Event) : void
      {
         if(param1 != null)
         {
            trace("GatewayManager :: onServiceStatus(): event:",param1.toString());
            if(param1 is NetStatusEvent)
            {
               trace("GatewayManager :: onServiceStatus(): received NetStatus forwarding to onServiceNetStatus()");
               onServiceNetStatus(param1 as NetStatusEvent);
            }
            else if(param1 is IOErrorEvent)
            {
               onServiceError(param1 as IOErrorEvent);
            }
            else if(param1 is SecurityErrorEvent)
            {
               onSecurityError(param1 as SecurityErrorEvent);
            }
         }
         else
         {
            trace("GatewayManager::onServiceStatus() : event received was null");
         }
      }
      
      private function onServiceNetStatus(param1:NetStatusEvent) : void
      {
         if(param1 != null)
         {
            if("error" == param1.info.level)
            {
               switch(param1.info.code)
               {
                  case "NetGroup.Connect.Failed":
                     trace("GatewayManager::onServiceNetStatus() ",param1.info.group,"failed to connect");
                     break;
                  case "NetConnection.Call.Failed":
                     trace("GatewayManager::onServiceNetStatus() call to:",param1.info.details,"failed");
                     trace("Here are the pending request IDs:");
                     for(var _loc2_:String in pendingRequests)
                     {
                        trace(_loc2_);
                     }
                     break;
                  default:
                     trace("GatewayManager::onServiceNetStatus() received error level event:",param1.info.code,param1.toString());
               }
            }
            else if("status" == param1.info.level)
            {
               switch(param1.info.code)
               {
                  case "NetConnection.Connect.Success":
                     connected = true;
                     break;
                  case "NetConnection.Connect.Closed":
                     trace("GatewayManager::onServiceNetStatus() the AMFPHP gateway connection has closed");
                     break;
                  case "NetConnection.Connect.NetworkChange":
                     trace("there has been a change in the network status");
                     break;
                  default:
                     trace("GatewayManager::onServiceNetStatus() received gateway status with info code:",param1.info.code,param1.toString());
               }
            }
            else
            {
               trace("GatewayManager::onServiceNetStatus() received unknown event:",param1.toString());
            }
         }
         else
         {
            trace("GatewayManager::onServiceNetStatus() event received was null");
         }
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         trace("GatewayManager::onSecurityError() SECURITY error:",param1.text);
      }
      
      private function onServiceError(param1:IOErrorEvent) : void
      {
         trace("GatewayManager::onServiceError() gets",JSON.stringify(param1));
      }
      
      private function onNetworkMonitorStatus(param1:Boolean) : void
      {
         connected = param1;
      }
   }
}

