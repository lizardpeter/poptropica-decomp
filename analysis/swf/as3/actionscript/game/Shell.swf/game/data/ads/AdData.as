package game.data.ads
{
   import game.util.DataUtils;
   
   public dynamic class AdData
   {
      
      public var campaign_type:String;
      
      public var campaign_name:String;
      
      public var offMain:Boolean = false;
      
      public var island:String;
      
      public var suffix:String;
      
      public var unbranded:Boolean = false;
      
      public var campaign_file1:String;
      
      public var campaign_file2:String;
      
      public var clickURL:String;
      
      public var impressionURL:String;
      
      public var videoFile:String;
      
      public var leftWrapper:String;
      
      public var rightWrapper:String;
      
      public var campaign_cap_count:int = 0;
      
      public var campaign_cap_period:int = 0;
      
      public var campaign_cap_group:int = 0;
      
      public var campaign_cap_num_visits:int = 0;
      
      public var campaign_cap_first_visit:Number = 0;
      
      public function AdData()
      {
         super();
      }
      
      public function parseLocalXML(param1:XML) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc2_:XMLList = param1.children();
         _loc3_ = _loc2_.length() - 1;
         while(_loc3_ != -1)
         {
            _loc4_ = String(_loc2_[_loc3_].name());
            _loc5_ = String(_loc2_[_loc3_]);
            if(_loc4_ == "offMain")
            {
               this[_loc4_] = DataUtils.getBoolean(_loc5_);
            }
            else
            {
               this[_loc4_] = _loc5_;
            }
            _loc3_--;
         }
      }
      
      public function isMobileType() : Boolean
      {
         return campaign_type.indexOf("Mobile") != -1;
      }
      
      public function toString() : String
      {
         return "[AdData type:" + campaign_type + " name:" + campaign_name + "]";
      }
   }
}

