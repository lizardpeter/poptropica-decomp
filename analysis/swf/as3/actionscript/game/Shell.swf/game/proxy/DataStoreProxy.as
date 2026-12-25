package game.proxy
{
   import engine.Manager;
   import engine.util.Command;
   import flash.net.SharedObject;
   import flash.net.URLVariables;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import game.data.CommunicationData;
   import game.data.comm.PopRequest;
   import game.data.comm.PopResponse;
   import game.data.profile.ProfileData;
   import game.managers.GatewayManager;
   import game.managers.ProfileManager;
   import game.util.PlatformUtils;
   import org.osflash.signals.Signal;
   
   public class DataStoreProxy extends Manager implements IDataStore2
   {
      
      private var limping:Boolean;
      
      protected var _commConfig:CommunicationData;
      
      protected var _secureHost:String = "";
      
      protected var _AMFPHPGateWayReady:Signal;
      
      protected var _inboundToken:Object = {};
      
      protected var _outboundToken:Object = {};
      
      protected var _gatewayManager:GatewayManager;
      
      public function DataStoreProxy()
      {
         super();
         _AMFPHPGateWayReady = new Signal();
      }
      
      public function init(param1:CommunicationData) : void
      {
         _gatewayManager = new GatewayManager(shellApi);
         _commConfig = param1;
         requestSecureHost();
         if(shellApi.networkMonitor)
         {
            shellApi.networkMonitor.statusUpdate.add(onNetworkMonitorStatus);
         }
      }
      
      public function store(param1:DataStoreRequest, param2:Function = null) : int
      {
         return call(param1,param2);
      }
      
      public function retrieve(param1:DataStoreRequest, param2:Function = null) : int
      {
         return call(param1,param2);
      }
      
      public function call(param1:DataStoreRequest, param2:Function = null) : int
      {
         var _loc3_:Object = null;
         var _loc5_:XML = null;
         var _loc4_:uint = uint(param1.hasOwnProperty("requestTimeoutMillis") ? param1.requestTimeoutMillis : 0);
         if(1 == param1.requestType)
         {
            switch(int(param1.dataDescriptor) - 27)
            {
               case 0:
                  _loc5_ = param1.requestData.hasOwnProperty("xmlData") ? param1.requestData.xmlData : null;
                  storeImageData(param1.requestData.imageData,param1.requestData.imageFormat,_loc5_,param1.requestData.campaign,param2);
                  return 0;
               default:
                  _loc3_ = extractStorageArgs(param1);
            }
         }
         else if(2 == param1.requestType)
         {
            _loc3_ = extractRetrievalArgs(param1);
         }
         else
         {
            trace("DataStoreProxy::call() Unknown requestType",param1.requestType);
         }
         return _loc3_ && _loc3_.methodArg ? sendToGatewayWithTimeout(_loc3_.methodArg,_loc3_.payloadArg,param2,_loc4_) : -1;
      }
      
      protected function extractStorageArgs(param1:DataStoreRequest) : Object
      {
         var _loc2_:Object = {
            "methodArg":null,
            "payloadArg":null
         };
         var _loc3_:uint = param1.dataDescriptor;
         trace("DataStoreProxy::extractStorageArgs() Unknown dataDescriptor",param1.dataDescriptor);
         return _loc2_;
      }
      
      protected function extractRetrievalArgs(param1:DataStoreRequest) : Object
      {
         var _loc2_:Object = {
            "methodArg":null,
            "payloadArg":null
         };
         switch(int(param1.dataDescriptor) - 17)
         {
            case 0:
               _loc2_.methodArg = "getFeatureStatus";
               _loc2_.payloadArg = param1.requestData.featureName;
               break;
            default:
               trace("DataStoreProxy::extractRetrievalArgs() Unknown dataDescriptor",param1.dataDescriptor);
         }
         return _loc2_;
      }
      
      private function storeImageData(param1:ByteArray, param2:String = "jpg", param3:XML = null, param4:String = null, param5:Function = null) : void
      {
         var _loc7_:PopResponse = null;
         var _loc6_:Object = {
            "suffix":param2,
            "login":activeProfile.login,
            "fullName":activeProfile.avatarName,
            "age":activeProfile.age,
            "gender":("male" == activeProfile.gender ? "M" : "F")
         };
         if(param3)
         {
            _loc6_.world = param3.toXMLString();
         }
         if(param4)
         {
            _loc6_.campaign = param4;
         }
         if(gatewayManager)
         {
            gatewayManager.sendJPG(commData.saveBinaryFileURL,param1,_loc6_);
         }
         else
         {
            _loc7_ = new PopResponse(22);
            _loc7_.error = "gateway manager is null";
         }
         if(_loc7_)
         {
            if(Boolean(param5))
            {
               param5(_loc7_);
            }
            else
            {
               tracePopResponse(_loc7_,"SiteProxy::storeJPG():");
            }
         }
      }
      
      protected function requestSecureHost() : void
      {
         var _loc1_:String = "/getPrefix.php";
         var _loc2_:Boolean = shellApi.networkAvailable();
         gatewayManager.connected = _loc2_;
         if(_loc2_)
         {
            if(!PlatformUtils.inBrowser)
            {
               _loc1_ = "http://" + gameHost + _loc1_;
            }
            trace("DataStoreProxy :: requestSecureHost : gets prefix from path",_loc1_);
            gatewayManager.makeConnection(_loc1_,null,onGetSecureHost);
         }
         else
         {
            useDefaultSecureURL();
            _AMFPHPGateWayReady.dispatch();
         }
         limping = !_loc2_;
      }
      
      protected function onGetSecureHost(param1:PopResponse) : void
      {
         var _loc2_:Boolean = false;
         _secureHost = "";
         if(param1)
         {
            if(!param1.succeeded)
            {
               trace("DataStoreProxy :: onGetSecureHost : oy, failed to get a successful response.",param1.error.toString());
               _loc2_ = true;
            }
            else if(param1.data)
            {
               _secureHost = param1.data.prefix;
               shellApi.logWWW("got prefix, secure host is",secureHost);
               gatewayManager.gatewayURL = secureHost + _commConfig.AMFPHPGatewayURL;
            }
            else
            {
               trace("DataStoreProxy :: onGetSecureHost : grr, failed to get prefix data, this should never happen.");
               _loc2_ = true;
            }
         }
         else
         {
            trace("DataStoreProxy :: onGetSecureHost : response was null. never supposed to happen.");
            _loc2_ = true;
         }
         trace("DataStoreProxy :: onGetSecureHost : dispatching gateway ready");
         if(_loc2_)
         {
            gatewayManager.connected = false;
            useDefaultSecureURL();
         }
         else
         {
            gatewayManager.connected = true;
            trace("DataStoreProxy :: onGetSecureHost : Using verified gatewayURL : " + _gatewayManager.gatewayURL);
         }
         AMFPHPGateWayReady.dispatch();
      }
      
      public function useDefaultSecureURL() : void
      {
         _secureHost = "https://www.poptropica.com";
         gatewayManager.gatewayURL = _secureHost + _commConfig.AMFPHPGatewayURL;
         trace("WARNING :: SiteProxy :: Using default gatewayURL : " + gatewayManager.gatewayURL);
      }
      
      protected function get userCredentials() : Object
      {
         return {
            "login":activeProfile.login,
            "pass_hash":activeProfile.pass_hash,
            "dbid":activeProfile.dbid
         };
      }
      
      protected function getLSO(param1:String) : SharedObject
      {
         var _loc2_:SharedObject = SharedObject.getLocal(param1,"/");
         _loc2_.objectEncoding = 0;
         return _loc2_;
      }
      
      protected function readLSO(param1:String) : SharedObject
      {
         var _loc4_:SharedObject = SharedObject.getLocal(param1,"/");
         _loc4_.objectEncoding = 0;
         var _loc3_:int = 0;
         for(var _loc2_:String in _loc4_.data)
         {
            shellApi.logWWW(_loc2_ + " == " + _loc4_.data[_loc2_]);
            _loc3_++;
         }
         shellApi.logWWW(param1,"contained",_loc3_,"properties");
         return _loc4_;
      }
      
      protected function refillLSO(param1:SharedObject, param2:Object) : void
      {
         var _loc4_:Object = param1.data.returnQuest;
         param1.clear();
         for(var _loc3_:String in param2)
         {
            param1.data[_loc3_] = param2[_loc3_];
         }
         if(_loc4_)
         {
            param1.data.returnQuest = _loc4_;
         }
      }
      
      public function cancelGatewayRequest(param1:int) : void
      {
         if(-1 < param1)
         {
            gatewayManager.cancelService(param1);
         }
      }
      
      protected function sendToGateway(param1:String, param2:Object, param3:Function) : int
      {
         var _loc4_:PopResponse = null;
         var _loc5_:String = null;
         if(gatewayManager)
         {
            return gatewayManager.requestService(param1,param2,param3);
         }
         _loc4_ = new PopResponse(22);
         _loc5_ = "Could not access gateway. ";
         _loc5_ = _loc5_ + (JSON.stringify(param2) + " did not get delivered to " + param1);
         _loc4_.error = _loc5_;
         onGatewayResult(_loc4_,param3);
         return -1;
      }
      
      protected function sendToGatewayWithTimeout(param1:String, param2:Object, param3:Function, param4:uint) : int
      {
         if(!param4)
         {
            return sendToGateway(param1,param2,param3);
         }
         var _loc6_:Timer = new Timer(param4,1);
         var _loc5_:int = sendToGateway(param1,param2,Command.create(handleGatewayResponse,param3,_loc6_));
         Command.callWithTimer(foregoRequest,_loc6_,gatewayManager.requestWithID(_loc5_),_loc5_,_loc6_);
         return _loc5_;
      }
      
      protected function handleGatewayResponse(param1:PopResponse, param2:Function, param3:Timer) : void
      {
         if(param3)
         {
            if(param3.running)
            {
               param3.stop();
            }
            param3 = null;
         }
         param2(param1);
      }
      
      protected function foregoRequest(param1:PopRequest, param2:int, param3:Timer) : void
      {
         var _loc4_:URLVariables = null;
         if(param1)
         {
            _loc4_ = new URLVariables();
            _loc4_.method = param1.method;
            _loc4_.payload = param1.payload;
            param1.handler(new PopResponse(22,_loc4_,"Request timed out after " + (param3.delay / 1000).toFixed(2) + " seconds"));
         }
         param3 = null;
         if(param2 > -1)
         {
            if(gatewayManager)
            {
               gatewayManager.cancelService(param2);
            }
         }
      }
      
      protected function onGatewayResult(param1:Object, param2:Function = null) : void
      {
         var _loc4_:PopResponse = new PopResponse();
         if(param1)
         {
            for(var _loc3_:String in param1)
            {
               switch(_loc3_)
               {
                  case "status":
                     if(param1.status)
                     {
                        _loc4_.status = param1.status;
                     }
                     else
                     {
                        _loc4_.status = 22;
                     }
                     break;
                  case "error":
                     if(param1.error)
                     {
                        _loc4_.error = param1.error;
                     }
                     break;
                  default:
                     if(!_loc4_.data)
                     {
                        _loc4_.data = new URLVariables();
                     }
                     _loc4_.data[_loc3_] = param1[_loc3_];
               }
            }
         }
         if(Boolean(param2))
         {
            param2.apply(null,[_loc4_]);
         }
         else
         {
            trace("onGatewayResult(): " + _loc4_.toString());
         }
      }
      
      private function onNetworkMonitorStatus(param1:Boolean) : void
      {
         gatewayManager.connected = param1;
         if(param1)
         {
            if(limping)
            {
               trace("+=+=+=+=+= We need to re-establish our gateway URL");
               requestSecureHost();
            }
         }
      }
      
      protected function tracePopResponse(param1:PopResponse, param2:String = "") : void
      {
         trace(param2,param1.toString());
      }
      
      protected function get activeProfile() : ProfileData
      {
         return ProfileManager(shellApi.getManager(ProfileManager)).active;
      }
      
      public function get commData() : CommunicationData
      {
         return _commConfig;
      }
      
      public function get gameHost() : String
      {
         return _commConfig.gameHost;
      }
      
      public function get fileHost() : String
      {
         return _commConfig.fileHost;
      }
      
      public function get secureHost() : String
      {
         return _secureHost;
      }
      
      public function get AMFPHPGateWayReady() : Signal
      {
         return _AMFPHPGateWayReady;
      }
      
      public function get inboundToken() : Object
      {
         return _inboundToken;
      }
      
      public function get outboundToken() : Object
      {
         return _outboundToken;
      }
      
      protected function get gatewayManager() : GatewayManager
      {
         return _gatewayManager;
      }
   }
}

