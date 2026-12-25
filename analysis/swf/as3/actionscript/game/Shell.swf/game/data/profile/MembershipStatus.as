package game.data.profile
{
   import flash.net.URLVariables;
   
   public class MembershipStatus
   {
      
      public static const MEMBERSHIP_UNKNOWN:uint = 1;
      
      public static const MEMBERSHIP_INVALID:uint = 2;
      
      public static const MEMBERSHIP_NONMEMBER:uint = 3;
      
      public static const MEMBERSHIP_ACTIVE:uint = 4;
      
      public static const MEMBERSHIP_EXTENDED:uint = 5;
      
      public static const MEMBERSHIP_EXPIRED:uint = 6;
      
      private static const statusCodes:Object = {
         "nologin":2,
         "dberror":1,
         "notmember":3,
         "active-renew":5,
         "active-norenew":4,
         "expired":6
      };
      
      public var statusCode:uint = 1;
      
      public var endDate:Date;
      
      public function MembershipStatus()
      {
         super();
      }
      
      public static function instanceFromURLVariables(param1:URLVariables) : MembershipStatus
      {
         var vars:URLVariables = param1;
         var niceDate:* = function(param1:String):String
         {
            var _loc3_:Array = param1.split(" ");
            if(_loc3_.length != 2)
            {
               throw new Error("funky timestamp format");
            }
            var _loc6_:String = _loc3_[1];
            _loc3_ = _loc3_[0].split("-");
            if(_loc3_.length != 3)
            {
               throw new Error("funky date format");
            }
            var _loc2_:String = _loc3_[0];
            var _loc5_:String = _loc3_[1];
            var _loc4_:String = _loc3_[2];
            return _loc5_ + "/" + _loc4_ + "/" + _loc2_ + " " + _loc6_;
         };
         var newInstance:MembershipStatus = new MembershipStatus();
         var code:uint = 0;
         if(vars && vars.hasOwnProperty("memstatus"))
         {
            code = uint(statusCodes[vars.memstatus]);
         }
         if(0 == code)
         {
            code = 1;
         }
         else if(code > 3)
         {
            newInstance.endDate = new Date(niceDate(vars.memdate));
         }
         newInstance.statusCode = code;
         return newInstance;
      }
   }
}

