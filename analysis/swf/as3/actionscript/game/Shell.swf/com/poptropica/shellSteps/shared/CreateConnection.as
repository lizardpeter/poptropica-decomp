package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import engine.managers.FileManager;
   import game.data.CommunicationData;
   import game.proxy.DataStoreProxy;
   import game.proxy.IDataStore2;
   
   public class CreateConnection extends ShellStep
   {
      
      protected const DEFAULT_CONFIG_PATH:String = "game/comm.xml";
      
      protected var dataStoreClass:Class = DataStoreProxy;
      
      public function CreateConnection()
      {
         super();
      }
      
      override protected function build() : void
      {
         trace("CreateConnection Step :: application url : " + AppConfig.applicationUrl);
         loadConnectionConfig("game/comm.xml");
      }
      
      protected function loadConnectionConfig(param1:String = "") : void
      {
         if(param1 == "")
         {
            param1 = "game/comm.xml";
         }
         var _loc2_:FileManager = FileManager(this.shellApi.getManager(FileManager));
         _loc2_.cacheFile(_loc2_.dataPrefix + param1,createConnection);
      }
      
      protected function createConnection(param1:XML = null) : void
      {
         var _loc2_:IDataStore2 = shellApi.addManager(new dataStoreClass(),IDataStore2) as IDataStore2;
         if(param1 != null)
         {
            _loc2_.AMFPHPGateWayReady.addOnce(built);
            _loc2_.init(createCommunicationData(param1));
         }
         else
         {
            trace("Error :: CreateConnection Step : communication configuration file failed to load.");
         }
      }
      
      protected function createCommunicationData(param1:XML) : CommunicationData
      {
         var _loc2_:CommunicationData = new CommunicationData();
         _loc2_.setupPHPDict(param1);
         setupHosts(_loc2_,param1);
         trace("CreateConnection Step :: createCommunicationData : set gameHost",_loc2_.gameHost,"fileHost",_loc2_.fileHost,"staticHost",_loc2_.staticHost);
         return _loc2_;
      }
      
      protected function setupHosts(param1:CommunicationData, param2:XML) : void
      {
         param1.assignHostConfig(param2);
      }
   }
}

