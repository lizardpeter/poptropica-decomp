class org.flashdevelop.utils.FlashConnect
{
   static var counter;
   static var interval;
   static var messages;
   static var onConnection;
   static var onReturnData;
   static var socket;
   static var status = 0;
   static var limit = 1000;
   static var host = "localhost";
   static var port = 1978;
   function FlashConnect()
   {
   }
   static function send(message)
   {
      if(messages == null)
      {
         initialize();
      }
      messages.push(message);
   }
   static function trace(value, level)
   {
      var _loc4_ = createMsgNode(value.toString(),level);
      send(_loc4_);
   }
   static function mtrace(value, method, path, line)
   {
      if(path.charAt(1) != ":")
      {
         path = "~/" + path;
      }
      var _loc6_ = path + ":" + line + ":" + value;
      trace(_loc6_,org.flashdevelop.utils.TraceLevel.DEBUG);
   }
   static function initialize()
   {
      counter = 0;
      messages = new Array();
      socket = new XMLSocket();
      socket.onData = function(data)
      {
         onReturnData(data);
      };
      socket.onConnect = function(success)
      {
         if(success)
         {
            status = 1;
         }
         else
         {
            status = -1;
         }
         onConnection();
      };
      interval = _global.setInterval(sendStack,50);
      socket.connect(host,port);
   }
   static function createMsgNode(message, level)
   {
      if(_global.isNaN(level))
      {
         level = org.flashdevelop.utils.TraceLevel.DEBUG;
      }
      var _loc4_ = new XMLNode(1,null);
      var _loc5_ = new XMLNode(3,_global.escape(message));
      _loc4_.attributes.state = level.toString();
      _loc4_.attributes.cmd = "trace";
      _loc4_.nodeName = "message";
      _loc4_.appendChild(_loc5_);
      return _loc4_;
   }
   static function sendStack()
   {
      var _loc2_;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc6_;
      if(messages.length > 0 && status == 1)
      {
         _loc2_ = new XML();
         _loc3_ = _loc2_.createElement("flashconnect");
         while(messages.length != 0)
         {
            counter++;
            if(counter > limit)
            {
               _global.clearInterval(interval);
               _loc4_ = new String("FlashConnect aborted. You have reached the limit of maximum messages.");
               _loc5_ = createMsgNode(_loc4_,org.flashdevelop.utils.TraceLevel.ERROR);
               _loc3_.appendChild(_loc5_);
               break;
            }
            _loc6_ = XMLNode(messages.shift());
            _loc3_.appendChild(_loc6_);
         }
         _loc2_.appendChild(_loc3_);
         socket.send(_loc2_);
      }
   }
}
