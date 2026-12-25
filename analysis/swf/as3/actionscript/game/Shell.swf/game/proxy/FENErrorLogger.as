package game.proxy
{
   import flash.net.URLVariables;
   
   public class FENErrorLogger
   {
      
      private var connection:Connection;
      
      private var payload:URLVariables;
      
      public function FENErrorLogger()
      {
         super();
      }
      
      public function log(param1:String) : void
      {
         if(connection)
         {
            payload.stack = param1;
            connection.connect("/crash-record.php",payload,"POST",onReply,onReply);
         }
      }
      
      public function init(param1:String, param2:String, param3:String, param4:String) : void
      {
         connection = new Connection();
         connection.prefix = param1;
         payload = new URLVariables();
         payload.login = param2;
         payload.platform = param3;
         payload.version = param4;
         payload.stack = null;
      }
      
      private function onReply(param1:*) : void
      {
         trace("FENErrorLogger::onReply()",param1);
      }
   }
}

