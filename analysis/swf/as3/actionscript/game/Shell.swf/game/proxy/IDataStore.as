package game.proxy
{
   import game.data.CommunicationData;
   import org.osflash.signals.Signal;
   
   public interface IDataStore
   {
      
      function get gameHost() : String;
      
      function get fileHost() : String;
      
      function get secureHost() : String;
      
      function get AMFPHPGateWayReady() : Signal;
      
      function get commData() : CommunicationData;
      
      function store(param1:DataStoreRequest, param2:Function = null) : int;
      
      function retrieve(param1:DataStoreRequest, param2:Function = null) : int;
      
      function init(param1:CommunicationData) : void;
      
      function cancelGatewayRequest(param1:int) : void;
      
      function useDefaultSecureURL() : void;
   }
}

