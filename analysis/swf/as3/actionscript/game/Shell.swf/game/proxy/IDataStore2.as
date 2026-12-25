package game.proxy
{
   public interface IDataStore2 extends IDataStore
   {
      
      function call(param1:DataStoreRequest, param2:Function = null) : int;
   }
}

