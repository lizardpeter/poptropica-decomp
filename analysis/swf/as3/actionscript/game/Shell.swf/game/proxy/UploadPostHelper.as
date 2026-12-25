package game.proxy
{
   import flash.events.*;
   import flash.net.*;
   import flash.utils.ByteArray;
   
   public class UploadPostHelper
   {
      
      private static var _boundary:String = "";
      
      public function UploadPostHelper()
      {
         super();
      }
      
      public static function getBoundary() : String
      {
         var _loc1_:int = 0;
         if(_boundary.length == 0)
         {
            _loc1_ = 0;
            while(_loc1_ < 32)
            {
               _boundary += String.fromCharCode(int(97 + Math.random() * 25));
               _loc1_++;
            }
         }
         return _boundary;
      }
      
      public static function getPostData(param1:String, param2:ByteArray, param3:Object = null) : ByteArray
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc7_:ByteArray = new ByteArray();
         _loc7_.endian = "bigEndian";
         if(param3 == null)
         {
            param3 = {};
         }
         param3.Filename = param1;
         for(var _loc5_:String in param3)
         {
            _loc7_ = BOUNDARY(_loc7_);
            _loc7_ = LINEBREAK(_loc7_);
            _loc4_ = "Content-Disposition: form-data; name=\"" + _loc5_ + "\"";
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc7_.writeByte(_loc4_.charCodeAt(_loc6_));
               _loc6_++;
            }
            _loc7_ = LINEBREAK(_loc7_);
            _loc7_ = LINEBREAK(_loc7_);
            _loc7_.writeUTFBytes(param3[_loc5_]);
            _loc7_ = LINEBREAK(_loc7_);
         }
         _loc7_ = BOUNDARY(_loc7_);
         _loc7_ = LINEBREAK(_loc7_);
         _loc4_ = "Content-Disposition: form-data; name=\"Filedata\"; filename=\"";
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc7_.writeByte(_loc4_.charCodeAt(_loc6_));
            _loc6_++;
         }
         _loc7_.writeUTFBytes(param1);
         _loc7_ = QUOTATIONMARK(_loc7_);
         _loc7_ = LINEBREAK(_loc7_);
         _loc4_ = "Content-Type: application/octet-stream";
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc7_.writeByte(_loc4_.charCodeAt(_loc6_));
            _loc6_++;
         }
         _loc7_ = LINEBREAK(_loc7_);
         _loc7_ = LINEBREAK(_loc7_);
         _loc7_.writeBytes(param2,0,param2.length);
         _loc7_ = LINEBREAK(_loc7_);
         _loc7_ = LINEBREAK(_loc7_);
         _loc7_ = BOUNDARY(_loc7_);
         _loc7_ = LINEBREAK(_loc7_);
         _loc4_ = "Content-Disposition: form-data; name=\"Upload\"";
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc7_.writeByte(_loc4_.charCodeAt(_loc6_));
            _loc6_++;
         }
         _loc7_ = LINEBREAK(_loc7_);
         _loc7_ = LINEBREAK(_loc7_);
         _loc4_ = "Submit Query";
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc7_.writeByte(_loc4_.charCodeAt(_loc6_));
            _loc6_++;
         }
         _loc7_ = LINEBREAK(_loc7_);
         _loc7_ = BOUNDARY(_loc7_);
         return DOUBLEDASH(_loc7_);
      }
      
      private static function BOUNDARY(param1:ByteArray) : ByteArray
      {
         var _loc2_:int = 0;
         var _loc3_:int = int(UploadPostHelper.getBoundary().length);
         param1 = DOUBLEDASH(param1);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            param1.writeByte(_boundary.charCodeAt(_loc2_));
            _loc2_++;
         }
         return param1;
      }
      
      private static function LINEBREAK(param1:ByteArray) : ByteArray
      {
         param1.writeShort(3338);
         return param1;
      }
      
      private static function QUOTATIONMARK(param1:ByteArray) : ByteArray
      {
         param1.writeByte(34);
         return param1;
      }
      
      private static function DOUBLEDASH(param1:ByteArray) : ByteArray
      {
         param1.writeShort(11565);
         return param1;
      }
   }
}

