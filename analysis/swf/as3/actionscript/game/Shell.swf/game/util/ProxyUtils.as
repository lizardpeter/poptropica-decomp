package game.util
{
   import flash.display.LoaderInfo;
   import flash.net.SharedObject;
   import flash.utils.Dictionary;
   
   public class ProxyUtils
   {
      
      public static const GENDER_MALE:String = "M";
      
      public static const GENDER_FEMALE:String = "F";
      
      public static var permanentEvents:Array;
      
      public static const AS2_ISLANDS:Vector.<String> = new <String>["backlot","bignate","boardwalk","charlie","counter","cryptid","early","gameshow","ghost","japan","moon","nabooti","nightwatch","peanuts","reality","shark","shipwreck","spy","steam","super","trade","train","vampire","villain","west","wimpy","woodland","zombie"];
      
      public static var idToItemMap:Dictionary = new Dictionary();
      
      public static var itemToIdMap:Dictionary = new Dictionary();
      
      public function ProxyUtils()
      {
         super();
      }
      
      public static function isAS2Island(param1:String) : Boolean
      {
         return AS2_ISLANDS.indexOf(param1.toLowerCase()) > -1;
      }
      
      public static function isTestServer(param1:String) : Boolean
      {
         var _loc2_:Boolean = param1.indexOf("ext2") > -1;
         var _loc5_:Boolean = param1.indexOf("proof") > -1;
         var _loc4_:Boolean = param1.indexOf("dev") > -1;
         var _loc3_:Boolean = param1.indexOf("mobile") > -1;
         var _loc8_:Boolean = param1.indexOf("island") > -1;
         var _loc7_:Boolean = _loc5_ || _loc2_ || _loc4_ || _loc3_ || _loc8_;
         var _loc6_:Boolean = 0 == param1.toLowerCase().indexOf("app:/");
         return _loc7_ || _loc6_;
      }
      
      public static function getBrowserHostFromLoaderUrl(param1:String) : String
      {
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:Boolean = 0 == param1.indexOf("app:/");
         var _loc2_:Boolean = 0 == param1.indexOf("file:/");
         var _loc3_:String = "";
         if(!(_loc6_ || _loc2_))
         {
            _loc4_ = param1.split("//");
            if("http:" != _loc4_[0] && "https:" != _loc4_[0])
            {
               throw new Error("Can\'t handle unknown URL protocol " + param1);
            }
            _loc5_ = _loc4_[1];
            while("/" == _loc5_.charAt(0))
            {
               _loc5_ = _loc5_.substr(1);
            }
            _loc4_ = _loc5_.split("/");
            if(_loc4_.length < 2)
            {
               throw new Error("Can\'t find the hostname in " + _loc5_);
            }
            _loc3_ = _loc4_[0];
         }
         else
         {
            trace("Error :: ProxyUtils : getBrowserHostLoaderUrl : not a browser url: " + param1);
         }
         return _loc3_;
      }
      
      public static function getQueryStringData(param1:LoaderInfo, param2:String = null) : Object
      {
         var _loc3_:Object = param1.parameters;
         return param2 ? _loc3_[param2] : _loc3_;
      }
      
      public static function convertEventToServerFormat(param1:String, param2:String) : String
      {
         if(param1 == "started")
         {
            param1 = "as3_started";
         }
         return param2.toLowerCase() + "_" + param1;
      }
      
      public static function convertIslandToAS2Format(param1:String) : String
      {
         if(param1.indexOf("_as3") != -1)
         {
            param1.substr(0,param1.length - 4);
         }
         return param1.substr(0,1).toUpperCase() + param1.substr(1);
      }
      
      public static function convertIslandToServerFormat(param1:String) : String
      {
         return param1.substr(0,1).toUpperCase() + param1.substr(1) + "_as3";
      }
      
      public static function convertIslandFromServerFormat(param1:String) : String
      {
         return param1.substr(0,1).toLowerCase() + param1.substr(1,param1.length - ("_as3".length + 1));
      }
      
      public static function convertItemToServerFormat(param1:String, param2:String = "", param3:Dictionary = null) : Number
      {
         var _loc4_:Number = NaN;
         if(DataUtils.validString(param2))
         {
            if(param2 == "custom" || param2 == "store")
            {
               _loc4_ = Number(param1);
            }
            else if(param3 != null)
            {
               if(param3.hasOwnProperty(param1))
               {
                  _loc4_ = Number(param3[param1]);
               }
               else
               {
                  trace("Error :: ProxyUtils :: convertItemToServerFormat :: card " + param1 + " from island " + param2 + " was not able to find a numeric id mapping.");
               }
            }
            else
            {
               trace("Error :: ProxyUtils :: convertItemToServerFormat :: card " + param1 + " is from island " + param2 + " and requires mapping to a numeric id.");
            }
         }
         else
         {
            _loc4_ = Number(param1);
            if(param3 != null)
            {
               if(param3.hasOwnProperty(param1))
               {
                  _loc4_ = Number(param3[param1]);
               }
               else
               {
                  trace("Error :: ProxyUtils :: convertItemToServerFormat :: card " + param1 + " from island " + param2 + " was not able to find a numeric id mapping.");
               }
            }
         }
         if(isNaN(_loc4_))
         {
            trace("ProxyUtils :: Warning, item " + param1 + " cannot be converted to a number and will not be saved to the server!");
         }
         return _loc4_;
      }
      
      public static function convertSceneToStorageFormat(param1:Object) : String
      {
         return convertSceneNameToStorageFormat(ClassUtils.getNameByObject(param1));
      }
      
      public static function convertSceneNameToStorageFormat(param1:String) : String
      {
         var _loc2_:int = param1.indexOf(":");
         return param1.substr(0,_loc2_) + "." + param1.substr(_loc2_ + 2);
      }
      
      public static function convertSceneToServerFormat(param1:*) : String
      {
         var _loc3_:String = null;
         if(param1 is String)
         {
            _loc3_ = param1;
         }
         else
         {
            _loc3_ = ClassUtils.getNameByObject(param1);
         }
         var _loc2_:Array = _loc3_.split(".");
         return _loc2_[3].split("::")[0];
      }
      
      public static function getIslandFromScene(param1:*) : String
      {
         var _loc3_:String = null;
         if(param1 is String)
         {
            _loc3_ = param1;
         }
         else
         {
            _loc3_ = ClassUtils.getNameByObject(param1);
         }
         var _loc2_:Array = _loc3_.split(".");
         if(_loc2_.length > 2)
         {
            return _loc2_[2];
         }
         return null;
      }
      
      public static function getSceneClass(param1:String, param2:String) : Class
      {
         var _loc4_:String = getSceneClassName(param1,param2);
         return ClassUtils.getClassByName(_loc4_);
      }
      
      public static function getSceneClassName(param1:String, param2:String) : String
      {
         return "game.scenes." + param2 + "." + (param1.substr(0,1).toLowerCase() + param1.substr(1)) + "." + (param1.substr(0,1).toUpperCase() + param1.substr(1));
      }
      
      public static function getSceneFilePath(param1:String) : String
      {
         var _loc2_:Array = String(param1.split("::")[0]).split(".");
         return _loc2_[1] + "/" + _loc2_[2] + "/" + _loc2_[3] + "/";
      }
      
      public static function getIslandAndScene(param1:String) : Array
      {
         var _loc2_:Array = String(param1.split("::")[0]).split(".");
         return [_loc2_[2],_loc2_[3]];
      }
      
      public static function convertGenderToServerFormat(param1:String) : String
      {
         var _loc2_:Boolean = "M" == param1 || "F" == param1;
         if(!_loc2_)
         {
            if(param1 == "female")
            {
               param1 = "F";
            }
            else
            {
               param1 = "M";
            }
         }
         return param1;
      }
      
      public static function convertGenderFromAS2ToServerFormat(param1:Number) : String
      {
         if(param1 == 0)
         {
            return "F";
         }
         return "M";
      }
      
      public static function get as2lso() : SharedObject
      {
         var _loc1_:SharedObject = SharedObject.getLocal("Char","/");
         _loc1_.objectEncoding = 0;
         return _loc1_;
      }
      
      public static function getAS2LSO(param1:String) : SharedObject
      {
         var _loc2_:SharedObject = SharedObject.getLocal(param1,"/");
         _loc2_.objectEncoding = 0;
         return _loc2_;
      }
      
      private static function extractPermanentEvents(param1:Array, param2:Boolean = false) : Array
      {
         var _loc4_:int = 0;
         var _loc6_:Boolean = false;
         var _loc3_:Array = [];
         var _loc5_:int = int(param1.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc6_ = "started" == param1[_loc4_];
            if(permanentEvents)
            {
               if(permanentEvents.indexOf(param1[_loc4_]) > -1)
               {
                  _loc6_ = true;
               }
            }
            else if(param2)
            {
               _loc6_ = true;
            }
            if(_loc6_)
            {
               _loc3_.push(param1[_loc4_]);
            }
            else
            {
               trace("SiteProxy :: completeEvent " + param1[_loc4_] + " is a temp event and will not be saved to the server.");
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function AS3IslandNameFromAS2IslandName(param1:String) : String
      {
         param1 = param1.toLowerCase();
         switch(param1)
         {
            case "bignate":
               return "bigNate";
            case "gameshow":
               return "gameShow";
            case "nightwatch":
               return "nightWatch";
            case "superpower":
               return "superPower";
            case "deepdive1":
               return "deepDive1";
            case "deepdive2":
               return "deepDive2";
            case "deepdive3":
               return "deepDive3";
            case "virushunter":
               return "virusHunter";
            default:
               return param1;
         }
      }
      
      public static function parsePopURL(param1:String) : Object
      {
         var _loc2_:Object = {
            "section":"",
            "island":"",
            "room":"",
            "scene":"",
            "playerX":NaN,
            "playerY":NaN,
            "direction":"left",
            "popup":"",
            "args":null
         };
         var _loc3_:Array = param1.split("://");
         if("pop" == _loc3_[0])
         {
            _loc3_ = _loc3_[1].split("/");
            if(_loc3_.length > 0)
            {
               _loc2_.section = _loc3_.shift();
               if("gameplay" == _loc2_.section)
               {
                  if(_loc3_.length > 0)
                  {
                     _loc2_.island = _loc3_.shift();
                     if(_loc3_.length > 0)
                     {
                        _loc2_.room = _loc2_.scene = _loc3_.shift();
                        if(_loc3_.length > 0)
                        {
                           _loc2_.playerX = _loc3_.shift();
                           if(_loc3_.length > 0)
                           {
                              _loc2_.playerY = _loc3_.shift();
                              if(_loc3_.length > 0)
                              {
                                 _loc2_.direction = _loc3_.shift();
                              }
                           }
                        }
                     }
                  }
               }
               else if("popup" == _loc2_.section)
               {
                  if(_loc3_.length > 0)
                  {
                     _loc2_.popup = _loc3_.shift();
                     if(_loc3_.length > 0)
                     {
                        _loc2_.args = _loc3_;
                     }
                  }
               }
               else if(_loc3_.length > 0)
               {
                  _loc2_.args = _loc3_;
               }
            }
         }
         return _loc2_;
      }
   }
}

