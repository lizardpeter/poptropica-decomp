package game.data
{
   import com.poptropica.AppConfig;
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   import game.util.ProxyUtils;
   
   public class CommunicationData
   {
      
      public var gameHost:String;
      
      public var fileHost:String;
      
      public var staticHost:String;
      
      public var sfsHost:String;
      
      private var _phpURLDict:Dictionary = new Dictionary();
      
      public function CommunicationData(param1:XML = null)
      {
         super();
         parseCommConfigXML(param1);
      }
      
      public function parseCommConfigXML(param1:XML) : void
      {
         if(param1 != null)
         {
            setupPHPDict(param1);
            assignHostConfig(param1);
         }
      }
      
      public function assignHostConfig(param1:XML) : void
      {
         trace("CommunicationData :: assignHostConfig : is production: " + AppConfig.production);
         if(AppConfig.production)
         {
            gameHost = DataUtils.getString(param1.host);
            fileHost = DataUtils.getString(param1.staticHost);
            staticHost = DataUtils.getString(param1.staticHost);
            sfsHost = DataUtils.getString(param1.sfs);
         }
         else
         {
            gameHost = DataUtils.getString(param1.testHost);
            fileHost = DataUtils.getString(param1.testHost);
            staticHost = DataUtils.getString(param1.testHost);
            sfsHost = DataUtils.getString(param1.sfsTest);
         }
         trace("CommunicationData :: assignHostConfig : set gameURL() gameHost:",gameHost,"fileHost:",fileHost,"staticHost:",staticHost);
      }
      
      public function deriveBrowserHost() : void
      {
         var _loc1_:String = AppConfig.applicationUrl;
         gameHost = ProxyUtils.getBrowserHostFromLoaderUrl(_loc1_);
      }
      
      public function setupPHPDict(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc5_:int = 0;
         var _loc4_:XMLList = param1.elements("url");
         var _loc2_:int = _loc4_.length();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc3_ = _loc4_[_loc5_] as XML;
            if(_loc3_ != null)
            {
               _phpURLDict[DataUtils.getString(_loc3_.attribute("id"))] = DataUtils.getString(_loc3_);
            }
            _loc5_++;
         }
      }
      
      public function get baseURL() : String
      {
         return _phpURLDict["base"];
      }
      
      public function get trackerURL() : String
      {
         return _phpURLDict["tracker"];
      }
      
      public function get AMFPHPGatewayURL() : String
      {
         return _phpURLDict["amfphp"];
      }
      
      public function get startedIslandsURL() : String
      {
         return _phpURLDict["started_islands"];
      }
      
      public function get memberStatusURL() : String
      {
         return _phpURLDict["getMemberStatus"];
      }
      
      public function get embedInfoURL() : String
      {
         return _phpURLDict["getEmbedInfo"];
      }
      
      public function get changeLookURL() : String
      {
         return _phpURLDict["changeLook"];
      }
      
      public function get visitSceneURL() : String
      {
         return _phpURLDict["visitScene"];
      }
      
      public function get takePhotoURL() : String
      {
         return _phpURLDict["takePhoto"];
      }
      
      public function get saveFeedItemURL() : String
      {
         return _phpURLDict["saveFeedItem"];
      }
      
      public function get partialRegistrationURL() : String
      {
         return _phpURLDict["partialRegistration"];
      }
      
      public function get getClosetLooksURL() : String
      {
         return _phpURLDict["getClosetLooks"];
      }
      
      public function get saveClosetLookURL() : String
      {
         return _phpURLDict["saveLookToCloset"];
      }
      
      public function get deleteClosetLookURL() : String
      {
         return _phpURLDict["deleteLookFromCloset"];
      }
      
      public function get surveyURL() : String
      {
         return _phpURLDict["survey"];
      }
      
      public function get saveBinaryFileURL() : String
      {
         return _phpURLDict["saveBinaryFile"];
      }
      
      public function get loginURL() : String
      {
         return _phpURLDict["login"];
      }
      
      public function get changePasswordURL() : String
      {
         return _phpURLDict["changePassword"];
      }
      
      public function get parentalEmailURL() : String
      {
         return _phpURLDict["parentalEmail"];
      }
      
      public function get playerCreditsURL() : String
      {
         return _phpURLDict["getCredits"];
      }
      
      public function get highScoreURL() : String
      {
         return _phpURLDict["highScore"];
      }
      
      public function get getQuidgetsURL() : String
      {
         return _phpURLDict["getQuidgets"];
      }
      
      public function get getCompletionsURL() : String
      {
         return _phpURLDict["getCompletions"];
      }
   }
}

